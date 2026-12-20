-- =============================================================================
-- ISKRA v4.4 — Bairros IBGE CD2022 (SP) · Lote 08
-- Pré-requisito: migration 202612200004_iskra_v4_territory_boundaries_uniqueness.sql
-- Idempotente (ON CONFLICT) · PostGIS qualificado em `extensions` · EPSG:4326
-- =============================================================================

BEGIN;
INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alpina', 'vila-alpina', 'sp-santo-andre-vila-alpina', true, 78)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54387 -23.65354,-46.54534 -23.654,-46.54713 -23.64938,-46.54582 -23.64801,-46.54558 -23.64814,-46.54611 -23.64931,-46.54529 -23.6507,-46.54356 -23.65117,-46.54055 -23.64981,-46.53831 -23.65401,-46.54363 -23.65415,-46.54387 -23.65354)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alpina'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Alzira', 'vila-alzira', 'sp-santo-andre-vila-alzira', true, 79)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52236 -23.67286,-46.5223 -23.67235,-46.52284 -23.67228,-46.52241 -23.66988,-46.52031 -23.66914,-46.52158 -23.667,-46.5172 -23.66544,-46.51679 -23.67041,-46.51765 -23.67392,-46.51725 -23.67473,-46.51821 -23.67459,-46.51867 -23.67539,-46.51915 -23.67527,-46.5194 -23.67611,-46.51975 -23.67602,-46.52024 -23.6784,-46.52067 -23.68102,-46.52155 -23.68091,-46.52187 -23.6821,-46.52323 -23.68191,-46.52574 -23.68365,-46.52736 -23.68283,-46.52749 -23.68147,-46.52663 -23.67819,-46.52522 -23.67656,-46.52349 -23.6769,-46.52236 -23.67286)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-alzira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila América', 'vila-america', 'sp-santo-andre-vila-america', true, 80)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51098 -23.66915,-46.51189 -23.66688,-46.51129 -23.66445,-46.50938 -23.6643,-46.50839 -23.66483,-46.50582 -23.66667,-46.50473 -23.66821,-46.50318 -23.66943,-46.50463 -23.67136,-46.50515 -23.67108,-46.50746 -23.67226,-46.50694 -23.67312,-46.50739 -23.6738,-46.50819 -23.67183,-46.51017 -23.67043,-46.51098 -23.66915)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-america'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Aquilino', 'vila-aquilino', 'sp-santo-andre-vila-aquilino', true, 81)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55323 -23.65219,-46.55384 -23.65136,-46.55422 -23.65156,-46.55466 -23.65122,-46.55483 -23.64997,-46.55364 -23.65066,-46.55291 -23.65025,-46.55241 -23.65044,-46.55291 -23.65104,-46.55224 -23.65121,-46.54989 -23.65464,-46.54888 -23.65524,-46.54956 -23.65669,-46.55071 -23.65775,-46.5539 -23.65907,-46.5538 -23.65587,-46.5543 -23.65384,-46.55332 -23.6534,-46.5539 -23.65258,-46.55323 -23.65219)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-aquilino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Assunção', 'vila-assuncao', 'sp-santo-andre-vila-assuncao', true, 82)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52284 -23.67228,-46.5223 -23.67235,-46.52246 -23.67365,-46.52349 -23.6769,-46.52522 -23.67656,-46.52653 -23.67805,-46.52749 -23.68147,-46.52736 -23.68283,-46.52863 -23.68317,-46.53094 -23.68135,-46.52648 -23.67563,-46.53043 -23.67193,-46.53117 -23.67171,-46.53147 -23.67089,-46.53278 -23.66853,-46.53191 -23.66655,-46.53145 -23.66421,-46.53003 -23.66209,-46.52952 -23.65994,-46.52674 -23.66182,-46.5221 -23.66609,-46.52077 -23.66825,-46.52031 -23.66914,-46.52241 -23.66988,-46.52284 -23.67228)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-assuncao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Bastos', 'vila-bastos', 'sp-santo-andre-vila-bastos', true, 83)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53441 -23.66089,-46.53439 -23.6614,-46.53546 -23.66141,-46.53541 -23.66047,-46.53869 -23.65925,-46.53934 -23.66019,-46.54006 -23.65937,-46.53523 -23.65647,-46.53402 -23.65785,-46.52952 -23.65994,-46.53003 -23.66209,-46.53145 -23.66421,-46.53211 -23.66378,-46.53164 -23.66199,-46.53269 -23.66158,-46.5323 -23.66082,-46.53328 -23.66041,-46.53365 -23.66119,-46.53441 -23.66089)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-bastos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Camilópolis', 'vila-camilopolis', 'sp-santo-andre-vila-camilopolis', true, 84)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.52376 -23.62165,-46.5245 -23.62306,-46.52468 -23.62475,-46.52676 -23.62815,-46.52779 -23.63124,-46.52917 -23.63096,-46.5303 -23.63141,-46.52991 -23.63053,-46.53016 -23.62893,-46.53201 -23.62752,-46.53048 -23.62585,-46.53123 -23.62185,-46.53163 -23.62195,-46.53121 -23.61915,-46.53276 -23.61869,-46.53196 -23.61617,-46.53324 -23.61425,-46.53208 -23.61409,-46.5311 -23.61467,-46.52933 -23.6138,-46.52286 -23.61386,-46.52216 -23.61566,-46.52376 -23.62165)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-camilopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Curuçá', 'vila-curuca', 'sp-santo-andre-vila-curuca', true, 85)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51237 -23.64102,-46.51001 -23.63806,-46.50817 -23.64021,-46.50905 -23.64195,-46.50784 -23.64194,-46.50867 -23.64443,-46.51012 -23.64588,-46.51029 -23.64775,-46.51072 -23.64689,-46.51156 -23.64756,-46.51291 -23.6453,-46.51553 -23.6477,-46.51835 -23.64736,-46.51994 -23.64819,-46.52214 -23.64727,-46.52492 -23.64748,-46.52143 -23.6411,-46.51893 -23.6416,-46.51544 -23.64062,-46.51237 -23.64102)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-curuca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Floresta', 'vila-floresta', 'sp-santo-andre-vila-floresta', true, 86)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54238 -23.67491,-46.54435 -23.67527,-46.54457 -23.67428,-46.54562 -23.67356,-46.54697 -23.67333,-46.54744 -23.67355,-46.54789 -23.67639,-46.55131 -23.67563,-46.55233 -23.67078,-46.55075 -23.67163,-46.54863 -23.67217,-46.54659 -23.67078,-46.54459 -23.67014,-46.54401 -23.66948,-46.54353 -23.66777,-46.54244 -23.66845,-46.54035 -23.66694,-46.53897 -23.6693,-46.53971 -23.66956,-46.53943 -23.67044,-46.53989 -23.67154,-46.54238 -23.67491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-floresta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Francisco Matarazzo', 'vila-francisco-matarazzo', 'sp-santo-andre-vila-francisco-matarazzo', true, 87)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51739 -23.63484,-46.51926 -23.63429,-46.52102 -23.63447,-46.52296 -23.63315,-46.51739 -23.63019,-46.51565 -23.6292,-46.51426 -23.63095,-46.51362 -23.63393,-46.51378 -23.6344,-46.51589 -23.63494,-46.51739 -23.63484)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-francisco-matarazzo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Gilda', 'vila-gilda', 'sp-santo-andre-vila-gilda', true, 88)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53747 -23.67639,-46.54002 -23.6741,-46.54174 -23.67413,-46.54 -23.67174,-46.53965 -23.67055,-46.53623 -23.66809,-46.53433 -23.66723,-46.53209 -23.66662,-46.53272 -23.66828,-46.5352 -23.67042,-46.53632 -23.67196,-46.53665 -23.67314,-46.53645 -23.67534,-46.53699 -23.67683,-46.53747 -23.67639)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-gilda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guaraciaba', 'vila-guaraciaba', 'sp-santo-andre-vila-guaraciaba', true, 89)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49466 -23.68903,-46.49754 -23.6895,-46.49767 -23.6909,-46.49891 -23.69015,-46.49928 -23.68508,-46.49586 -23.68241,-46.49298 -23.68292,-46.49175 -23.68219,-46.4853 -23.68522,-46.48592 -23.68755,-46.48694 -23.6888,-46.48865 -23.68993,-46.48973 -23.68924,-46.48943 -23.69001,-46.4901 -23.69022,-46.49147 -23.68969,-46.49135 -23.69003,-46.49244 -23.69071,-46.49283 -23.68955,-46.49399 -23.68998,-46.49398 -23.69166,-46.49479 -23.68985,-46.49466 -23.68903)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guaraciaba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guarani', 'vila-guarani', 'sp-santo-andre-vila-guarani', true, 90)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49716 -23.67565,-46.4995 -23.67543,-46.50164 -23.66999,-46.49708 -23.67085,-46.4972 -23.67043,-46.49657 -23.67049,-46.49591 -23.67236,-46.49658 -23.67589,-46.49716 -23.67565)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guarani'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Guiomar', 'vila-guiomar', 'sp-santo-andre-vila-guiomar', true, 91)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53905 -23.65401,-46.53805 -23.65401,-46.53684 -23.65736,-46.54159 -23.66032,-46.54426 -23.66036,-46.54648 -23.66176,-46.54679 -23.66116,-46.54794 -23.66096,-46.54967 -23.65864,-46.5502 -23.65822,-46.55176 -23.65845,-46.55017 -23.65738,-46.54921 -23.65607,-46.54874 -23.65442,-46.54875 -23.65187,-46.54713 -23.64938,-46.54534 -23.654,-46.54387 -23.65354,-46.54363 -23.65415,-46.53905 -23.65401)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-guiomar'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Helena', 'vila-helena', 'sp-santo-andre-vila-helena', true, 92)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51657 -23.68457,-46.52111 -23.68316,-46.52073 -23.68279,-46.52142 -23.68224,-46.52067 -23.68102,-46.51975 -23.67602,-46.5194 -23.67611,-46.51915 -23.67527,-46.51867 -23.67539,-46.51807 -23.67462,-46.51725 -23.67473,-46.51626 -23.67669,-46.51443 -23.67741,-46.51556 -23.67802,-46.51497 -23.67933,-46.51328 -23.6786,-46.51284 -23.6795,-46.51444 -23.6802,-46.51201 -23.6851,-46.51287 -23.68629,-46.51333 -23.6859,-46.51455 -23.68825,-46.51515 -23.68767,-46.51528 -23.6861,-46.51638 -23.68517,-46.51657 -23.68457)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-helena'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Homero Thon', 'vila-homero-thon', 'sp-santo-andre-vila-homero-thon', true, 93)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50194 -23.66997,-46.50297 -23.66967,-46.50462 -23.66841,-46.50582 -23.66667,-46.50949 -23.66422,-46.50741 -23.66444,-46.50424 -23.66338,-46.50055 -23.66573,-46.49713 -23.66822,-46.49657 -23.67049,-46.4972 -23.67043,-46.49708 -23.67085,-46.49868 -23.67031,-46.50194 -23.66997)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-homero-thon'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Humaitá', 'vila-humaita', 'sp-santo-andre-vila-humaita', true, 94)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50463 -23.67136,-46.50318 -23.66943,-46.50143 -23.67028,-46.49906 -23.67667,-46.50169 -23.67643,-46.50111 -23.6774,-46.50181 -23.67743,-46.50198 -23.67691,-46.5034 -23.67735,-46.50543 -23.67965,-46.50739 -23.6738,-46.50694 -23.67312,-46.50746 -23.67226,-46.50515 -23.67108,-46.50463 -23.67136)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-humaita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila João Ramalho', 'vila-joao-ramalho', 'sp-santo-andre-vila-joao-ramalho', true, 95)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50664 -23.71593,-46.51057 -23.71481,-46.51069 -23.71504,-46.51161 -23.71384,-46.51272 -23.71346,-46.51098 -23.71277,-46.51045 -23.71227,-46.5105 -23.71176,-46.50709 -23.70918,-46.50609 -23.70863,-46.50545 -23.70926,-46.5031 -23.70667,-46.50145 -23.7097,-46.50479 -23.71259,-46.50392 -23.71429,-46.50436 -23.71508,-46.50485 -23.71467,-46.50524 -23.7162,-46.50664 -23.71593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-joao-ramalho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Junqueira', 'vila-junqueira', 'sp-santo-andre-vila-junqueira', true, 96)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51176 -23.69216,-46.5129 -23.69078,-46.51155 -23.68903,-46.51185 -23.68761,-46.51143 -23.68755,-46.51079 -23.6886,-46.5098 -23.68914,-46.50872 -23.68909,-46.50868 -23.69057,-46.50835 -23.69125,-46.50868 -23.69295,-46.50917 -23.69346,-46.50988 -23.69355,-46.51176 -23.69216)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-junqueira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Linda', 'vila-linda', 'sp-santo-andre-vila-linda', true, 97)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51764 -23.68438,-46.51657 -23.68457,-46.51519 -23.68632,-46.51512 -23.68809,-46.51623 -23.68945,-46.52143 -23.69061,-46.52181 -23.69059,-46.52214 -23.68932,-46.52283 -23.68935,-46.52357 -23.68966,-46.5241 -23.691,-46.52592 -23.69183,-46.52635 -23.691,-46.52614 -23.69071,-46.52553 -23.68697,-46.52613 -23.68655,-46.52541 -23.68414,-46.52595 -23.68392,-46.52574 -23.68365,-46.52323 -23.68191,-46.52187 -23.6821,-46.52155 -23.68091,-46.52072 -23.68112,-46.52142 -23.68224,-46.52073 -23.68279,-46.52111 -23.68316,-46.51757 -23.68402,-46.51764 -23.68438)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-linda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Lucinda', 'vila-lucinda', 'sp-santo-andre-vila-lucinda', true, 98)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5115 -23.62673,-46.5117 -23.63354,-46.51378 -23.6344,-46.51426 -23.63095,-46.51555 -23.62956,-46.51595 -23.62811,-46.51733 -23.62692,-46.51947 -23.62649,-46.5201 -23.62548,-46.51833 -23.6253,-46.51781 -23.62484,-46.51691 -23.62421,-46.51656 -23.62464,-46.51458 -23.62315,-46.514 -23.62348,-46.51306 -23.62165,-46.51248 -23.6222,-46.51165 -23.62161,-46.50985 -23.62374,-46.51147 -23.62613,-46.5115 -23.62673)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-lucinda'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Lutécia', 'vila-lutecia', 'sp-santo-andre-vila-lutecia', true, 99)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50259 -23.69203,-46.50164 -23.69186,-46.50172 -23.69151,-46.49808 -23.69094,-46.49847 -23.69261,-46.5005 -23.69303,-46.49933 -23.69452,-46.50004 -23.69478,-46.50289 -23.69449,-46.50414 -23.69469,-46.50357 -23.69792,-46.50374 -23.69872,-46.50406 -23.698,-46.50442 -23.69808,-46.50476 -23.69476,-46.50678 -23.6932,-46.50701 -23.69216,-46.50267 -23.69166,-46.50259 -23.69203)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-lutecia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Luzita', 'vila-luzita', 'sp-santo-andre-vila-luzita', true, 100)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50722 -23.70435,-46.50834 -23.70481,-46.50915 -23.70358,-46.50938 -23.70369,-46.50948 -23.70283,-46.51077 -23.7008,-46.50594 -23.69834,-46.50678 -23.6932,-46.50489 -23.69452,-46.50465 -23.69524,-46.5043 -23.69736,-46.50447 -23.69948,-46.50321 -23.70473,-46.50518 -23.70437,-46.50703 -23.7049,-46.50722 -23.70435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-luzita'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Metalúrgica', 'vila-metalurgica', 'sp-santo-andre-vila-metalurgica', true, 101)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53135 -23.62108,-46.53163 -23.62195,-46.53123 -23.62185,-46.53048 -23.62585,-46.53201 -23.62752,-46.53016 -23.62893,-46.52991 -23.63053,-46.53038 -23.63157,-46.53721 -23.63239,-46.53632 -23.63425,-46.53502 -23.63516,-46.53414 -23.63819,-46.53505 -23.63816,-46.53639 -23.63883,-46.54801 -23.61953,-46.54927 -23.61799,-46.55116 -23.61667,-46.55031 -23.61603,-46.54826 -23.61641,-46.54541 -23.61585,-46.54615 -23.61124,-46.54465 -23.61084,-46.54655 -23.60808,-46.54804 -23.60609,-46.54654 -23.6057,-46.54477 -23.60799,-46.53506 -23.61405,-46.53441 -23.61438,-46.53324 -23.61425,-46.53196 -23.61617,-46.53276 -23.61869,-46.53121 -23.61915,-46.53135 -23.62108)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-metalurgica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Palmares', 'vila-palmares', 'sp-santo-andre-vila-palmares', true, 102)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55865 -23.64512,-46.55763 -23.64612,-46.55655 -23.6485,-46.55596 -23.64886,-46.55541 -23.64844,-46.55485 -23.64919,-46.55291 -23.65025,-46.55364 -23.65066,-46.55483 -23.64997,-46.55466 -23.65122,-46.55422 -23.65156,-46.56128 -23.65517,-46.5629 -23.6538,-46.56352 -23.65239,-46.56483 -23.65097,-46.56721 -23.65016,-46.56481 -23.64681,-46.56189 -23.64568,-46.5606 -23.64372,-46.55865 -23.64512)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-palmares'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Pires', 'vila-pires', 'sp-santo-andre-vila-pires', true, 103)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51213 -23.66961,-46.51098 -23.66915,-46.51017 -23.67043,-46.50819 -23.67183,-46.50532 -23.68017,-46.50532 -23.68195,-46.506 -23.68441,-46.50637 -23.6837,-46.51041 -23.68425,-46.51232 -23.68442,-46.51444 -23.6802,-46.51284 -23.6795,-46.51328 -23.6786,-46.51497 -23.67933,-46.51556 -23.67802,-46.51443 -23.67741,-46.51626 -23.67669,-46.51765 -23.67392,-46.51687 -23.67087,-46.51379 -23.67049,-46.51213 -23.66961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-pires'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Príncipe de Gales', 'vila-principe-de-gales', 'sp-santo-andre-vila-principe-de-gales', true, 104)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54703 -23.66198,-46.54621 -23.66264,-46.54827 -23.66377,-46.55154 -23.66683,-46.55315 -23.66742,-46.55984 -23.65771,-46.56005 -23.65736,-46.55975 -23.65691,-46.55855 -23.65841,-46.55902 -23.65866,-46.55839 -23.65949,-46.55538 -23.65995,-46.5526 -23.65848,-46.5502 -23.65822,-46.54794 -23.66096,-46.54679 -23.66116,-46.54642 -23.66188,-46.54703 -23.66198)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-principe-de-gales'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Progresso', 'vila-progresso', 'sp-santo-andre-vila-progresso', true, 105)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49936 -23.68342,-46.4997 -23.68284,-46.50197 -23.6832,-46.5019 -23.68359,-46.50293 -23.68377,-46.50473 -23.6811,-46.50527 -23.68091,-46.50543 -23.67965,-46.5034 -23.67735,-46.50198 -23.67691,-46.50181 -23.67743,-46.50111 -23.6774,-46.50169 -23.67643,-46.49906 -23.67667,-46.49868 -23.67765,-46.49784 -23.6776,-46.49819 -23.67815,-46.49617 -23.68131,-46.49586 -23.68241,-46.49928 -23.68508,-46.49936 -23.68342)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Sacadura Cabral', 'vila-sacadura-cabral', 'sp-santo-andre-vila-sacadura-cabral', true, 106)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55607 -23.65986,-46.55839 -23.65949,-46.55902 -23.65866,-46.55855 -23.65841,-46.55975 -23.65691,-46.56005 -23.65736,-46.56117 -23.65536,-46.55587 -23.65244,-46.55384 -23.65136,-46.55323 -23.65219,-46.5539 -23.65258,-46.55332 -23.6534,-46.5543 -23.65384,-46.5538 -23.65587,-46.5539 -23.65907,-46.55496 -23.65982,-46.55607 -23.65986)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-sacadura-cabral'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Scarpelli', 'vila-scarpelli', 'sp-santo-andre-vila-scarpelli', true, 107)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54633 -23.68234,-46.54936 -23.68112,-46.54755 -23.67561,-46.54744 -23.67355,-46.54562 -23.67356,-46.54457 -23.67428,-46.54435 -23.67527,-46.54255 -23.67511,-46.54377 -23.67692,-46.53912 -23.67963,-46.54426 -23.68275,-46.54488 -23.6829,-46.54633 -23.68234)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-scarpelli'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Suíça', 'vila-suica', 'sp-santo-andre-vila-suica', true, 108)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.49633 -23.69586,-46.49651 -23.69676,-46.49582 -23.69759,-46.49631 -23.69875,-46.4997 -23.69922,-46.49973 -23.6997,-46.50211 -23.69966,-46.50214 -23.69998,-46.50417 -23.70039,-46.50447 -23.6986,-46.50442 -23.69808,-46.50406 -23.698,-46.50374 -23.69872,-46.50354 -23.69848,-46.50414 -23.69469,-46.49933 -23.69452,-46.50041 -23.69334,-46.50015 -23.69272,-46.49974 -23.69312,-46.49847 -23.69261,-46.49744 -23.69297,-46.49646 -23.69414,-46.49633 -23.69586)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-suica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Tibiriçá', 'vila-tibirica', 'sp-santo-andre-vila-tibirica', true, 109)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50403 -23.68764,-46.50269 -23.68794,-46.50322 -23.68827,-46.50261 -23.69018,-46.50267 -23.69166,-46.50407 -23.69189,-46.50615 -23.69224,-46.50621 -23.69182,-46.50701 -23.69216,-46.50736 -23.68941,-46.50697 -23.68717,-46.5065 -23.68712,-46.50635 -23.68803,-46.50403 -23.68764)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-tibirica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Valparaíso', 'vila-valparaiso', 'sp-santo-andre-vila-valparaiso', true, 110)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54707 -23.66311,-46.54621 -23.66264,-46.54367 -23.66463,-46.54089 -23.666,-46.54035 -23.66694,-46.54244 -23.66845,-46.54353 -23.66777,-46.54401 -23.66948,-46.54459 -23.67014,-46.54659 -23.67078,-46.54863 -23.67217,-46.5498 -23.67189,-46.5518 -23.67132,-46.55233 -23.67078,-46.55315 -23.66927,-46.55315 -23.66742,-46.55088 -23.66637,-46.54854 -23.66398,-46.54707 -23.66311)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-valparaiso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Vila Vitória', 'vila-vitoria', 'sp-santo-andre-vila-vitoria', true, 111)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.51143 -23.68755,-46.51217 -23.68743,-46.51352 -23.68897,-46.51455 -23.68825,-46.51333 -23.6859,-46.51287 -23.68629,-46.51201 -23.6851,-46.51232 -23.68442,-46.50637 -23.6837,-46.506 -23.68441,-46.50697 -23.68717,-46.50736 -23.68941,-46.50689 -23.69272,-46.50821 -23.69329,-46.50868 -23.69295,-46.50835 -23.69125,-46.50872 -23.68909,-46.5096 -23.6892,-46.51047 -23.68879,-46.51143 -23.68755)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'vila-vitoria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Waisberg I', 'waisberg-i', 'sp-santo-andre-waisberg-i', true, 112)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.48556 -23.73144,-46.48304 -23.73567,-46.48609 -23.73593,-46.48596 -23.73513,-46.48644 -23.7351,-46.48679 -23.73426,-46.48642 -23.73344,-46.48583 -23.73314,-46.48696 -23.73338,-46.48684 -23.73239,-46.48589 -23.73165,-46.48714 -23.73083,-46.48738 -23.72977,-46.48702 -23.72853,-46.486 -23.73127,-46.48556 -23.73144)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'waisberg-i'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santo André', 'santo-andre', 'Waisberg II', 'waisberg-ii', 'sp-santo-andre-waisberg-ii', true, 113)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santo-andre', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.47755 -23.74326,-46.47535 -23.74694,-46.47191 -23.75038,-46.47197 -23.75111,-46.47351 -23.75285,-46.47412 -23.75437,-46.47507 -23.75371,-46.47495 -23.75185,-46.47549 -23.7491,-46.47695 -23.74791,-46.47611 -23.74936,-46.47577 -23.75096,-46.47593 -23.75128,-46.47764 -23.75087,-46.47618 -23.75194,-46.47607 -23.7531,-46.47914 -23.753,-46.47954 -23.75221,-46.48081 -23.75306,-46.48127 -23.75307,-46.4817 -23.75237,-46.48175 -23.75304,-46.48314 -23.75349,-46.48334 -23.75391,-46.48422 -23.75331,-46.48523 -23.7536,-46.48648 -23.75335,-46.48726 -23.75266,-46.48743 -23.75177,-46.48647 -23.75152,-46.48543 -23.75181,-46.48443 -23.75104,-46.48291 -23.75056,-46.48633 -23.7508,-46.48691 -23.74966,-46.48658 -23.74899,-46.4862 -23.74846,-46.48308 -23.74741,-46.48222 -23.74736,-46.48211 -23.74681,-46.48712 -23.74761,-46.48754 -23.74625,-46.48709 -23.74545,-46.48823 -23.74519,-46.48812 -23.74421,-46.48757 -23.7438,-46.48597 -23.74389,-46.48755 -23.74314,-46.48727 -23.74274,-46.48496 -23.74309,-46.48668 -23.74236,-46.48725 -23.74149,-46.48689 -23.7408,-46.48585 -23.74059,-46.48408 -23.74091,-46.48656 -23.73992,-46.48683 -23.73818,-46.48535 -23.73777,-46.48544 -23.73689,-46.48318 -23.73621,-46.48244 -23.7364,-46.47755 -23.74326)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santo-andre' AND n.slug = 'waisberg-ii'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: Santos (3548500) — 70 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'santos', 'Santos', '/maps/sp-santos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Alemoa', 'alemoa', 'sp-santos-alemoa', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39622 -23.92486,-46.39956 -23.9234,-46.40056 -23.92246,-46.40149 -23.92083,-46.40106 -23.91976,-46.39975 -23.91914,-46.39831 -23.91907,-46.38888 -23.91955,-46.38389 -23.92072,-46.38216 -23.92054,-46.38059 -23.91978,-46.38077 -23.9225,-46.36315 -23.92511,-46.3624 -23.92578,-46.36227 -23.92432,-46.36109 -23.92452,-46.34879 -23.92664,-46.34892 -23.92783,-46.34961 -23.93069,-46.37738 -23.92652,-46.38511 -23.92679,-46.38492 -23.92552,-46.3925 -23.92436,-46.39418 -23.92438,-46.39564 -23.9251,-46.39622 -23.92486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'alemoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Aparecida', 'aparecida', 'sp-santos-aparecida', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30128 -23.97783,-46.30972 -23.98408,-46.31592 -23.97835,-46.311 -23.97269,-46.30583 -23.96848,-46.30224 -23.97095,-46.3017 -23.9739,-46.29881 -23.97591,-46.30128 -23.97783)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'aparecida'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Areia Branca', 'areia-branca', 'sp-santos-areia-branca', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37176 -23.94924,-46.37344 -23.95128,-46.37702 -23.95062,-46.37714 -23.94615,-46.37653 -23.94364,-46.3755 -23.94167,-46.36917 -23.94601,-46.37176 -23.94924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'areia-branca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Bagres', 'bagres', 'sp-santos-bagres', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35044 -23.9074,-46.3507 -23.90807,-46.3516 -23.90855,-46.34472 -23.90755,-46.34137 -23.90896,-46.34297 -23.91104,-46.34331 -23.91428,-46.34438 -23.91539,-46.34795 -23.91617,-46.35806 -23.91625,-46.35873 -23.91424,-46.35851 -23.91249,-46.35676 -23.90918,-46.35635 -23.90788,-46.3565 -23.90703,-46.35331 -23.90632,-46.35044 -23.9074)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'bagres'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Bom Retiro', 'bom-retiro', 'sp-santos-bom-retiro', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37828 -23.93983,-46.38124 -23.93779,-46.38072 -23.9368,-46.38281 -23.93527,-46.3814 -23.93388,-46.37982 -23.93316,-46.37919 -23.93329,-46.38075 -23.93454,-46.38077 -23.93528,-46.37919 -23.93513,-46.37864 -23.93569,-46.37859 -23.93633,-46.37783 -23.93626,-46.3774 -23.93687,-46.37553 -23.93599,-46.37236 -23.93412,-46.37057 -23.93449,-46.3696 -23.93547,-46.37419 -23.94086,-46.372 -23.94223,-46.37188 -23.9428,-46.37261 -23.94363,-46.37828 -23.93983)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'bom-retiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Boqueirão', 'boqueirao', 'sp-santos-boqueirao', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31982 -23.96828,-46.32011 -23.97273,-46.32171 -23.97451,-46.32951 -23.97166,-46.32791 -23.95915,-46.32774 -23.95788,-46.3273 -23.95737,-46.32149 -23.95788,-46.31653 -23.96128,-46.3193 -23.96341,-46.31982 -23.96828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'boqueirao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Cabuçu', 'cabucu', 'sp-santos-cabucu', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.2216 -23.89513,-46.22067 -23.89635,-46.221 -23.89661,-46.22057 -23.89729,-46.22149 -23.89768,-46.22188 -23.89829,-46.22192 -23.90048,-46.22133 -23.90177,-46.22151 -23.90283,-46.22209 -23.90281,-46.22286 -23.90212,-46.22283 -23.90082,-46.22366 -23.90073,-46.22448 -23.90009,-46.22403 -23.89937,-46.22307 -23.89915,-46.2228 -23.89865,-46.22256 -23.89739,-46.22324 -23.89732,-46.22259 -23.89659,-46.22274 -23.89624,-46.22332 -23.89649,-46.22362 -23.89601,-46.22452 -23.89593,-46.22471 -23.8956,-46.2263 -23.89615,-46.22694 -23.89652,-46.22674 -23.89752,-46.22755 -23.89821,-46.22923 -23.8969,-46.22923 -23.89378,-46.23055 -23.89391,-46.23183 -23.89517,-46.23304 -23.89455,-46.24276 -23.89462,-46.2442 -23.8936,-46.24505 -23.89556,-46.24547 -23.8954,-46.24548 -23.89473,-46.24697 -23.89388,-46.2494 -23.89374,-46.25195 -23.89164,-46.25451 -23.89097,-46.25488 -23.88983,-46.25384 -23.8889,-46.254 -23.88673,-46.25206 -23.88556,-46.25144 -23.88476,-46.25144 -23.88337,-46.25046 -23.88275,-46.24865 -23.88255,-46.24869 -23.88377,-46.24788 -23.8858,-46.24576 -23.88791,-46.24483 -23.88817,-46.24458 -23.88941,-46.24341 -23.89088,-46.23614 -23.88802,-46.23642 -23.88747,-46.23615 -23.88702,-46.23658 -23.88645,-46.23618 -23.88564,-46.23642 -23.88513,-46.2346 -23.88289,-46.23477 -23.88158,-46.23536 -23.88095,-46.23514 -23.87944,-46.23477 -23.87864,-46.23388 -23.87839,-46.23121 -23.87586,-46.23129 -23.87667,-46.23082 -23.87699,-46.23117 -23.87785,-46.23046 -23.87772,-46.23042 -23.87859,-46.22934 -23.87836,-46.22946 -23.87914,-46.22891 -23.87953,-46.2289 -23.88165,-46.22815 -23.8833,-46.22672 -23.88398,-46.22597 -23.88356,-46.22541 -23.88419,-46.22438 -23.88435,-46.22503 -23.88794,-46.22308 -23.88908,-46.22216 -23.88888,-46.22184 -23.88825,-46.22126 -23.88866,-46.22052 -23.88819,-46.21993 -23.88848,-46.22006 -23.88928,-46.21963 -23.8905,-46.22031 -23.89058,-46.2206 -23.89326,-46.22162 -23.89452,-46.2216 -23.89513)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'cabucu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Campo Grande', 'campo-grande', 'sp-santos-campo-grande', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33868 -23.95392,-46.33106 -23.95233,-46.33183 -23.95894,-46.33838 -23.96136,-46.34547 -23.96419,-46.34436 -23.95514,-46.33868 -23.95392)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'campo-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Caneleira', 'caneleira', 'sp-santos-caneleira', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36383 -23.94684,-46.36807 -23.94467,-46.36443 -23.94016,-46.36244 -23.94055,-46.36261 -23.94102,-46.36069 -23.94089,-46.36111 -23.94147,-46.36181 -23.94159,-46.36264 -23.94375,-46.36219 -23.94428,-46.35951 -23.94482,-46.3596 -23.94633,-46.36042 -23.94679,-46.36072 -23.94747,-46.36209 -23.94812,-46.36258 -23.94806,-46.36383 -23.94684)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'caneleira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Caruara', 'caruara', 'sp-santos-caruara', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.19424 -23.88754,-46.19562 -23.88706,-46.1953 -23.88621,-46.19589 -23.88603,-46.19784 -23.88619,-46.19885 -23.887,-46.19937 -23.88676,-46.20127 -23.88729,-46.20119 -23.88579,-46.20053 -23.88502,-46.20026 -23.88386,-46.19952 -23.88375,-46.19826 -23.8826,-46.19826 -23.88221,-46.1985 -23.88181,-46.20013 -23.88168,-46.19983 -23.88111,-46.2002 -23.88034,-46.19976 -23.87955,-46.20029 -23.87908,-46.19999 -23.87832,-46.2002 -23.87711,-46.20067 -23.87656,-46.20168 -23.87647,-46.20219 -23.87503,-46.20135 -23.87607,-46.20029 -23.87643,-46.19985 -23.87716,-46.19938 -23.87915,-46.19951 -23.88021,-46.19851 -23.88013,-46.1972 -23.88117,-46.19616 -23.8809,-46.19408 -23.88031,-46.19143 -23.88157,-46.19157 -23.88251,-46.1893 -23.88165,-46.18573 -23.8821,-46.18223 -23.88184,-46.18055 -23.88255,-46.17981 -23.88233,-46.17894 -23.88262,-46.17856 -23.8823,-46.17863 -23.88337,-46.17803 -23.88333,-46.17913 -23.88431,-46.17807 -23.88513,-46.1784 -23.88561,-46.17917 -23.88553,-46.17923 -23.88594,-46.17739 -23.88646,-46.17779 -23.88723,-46.17958 -23.88732,-46.18393 -23.88863,-46.18943 -23.89156,-46.18986 -23.88907,-46.19326 -23.89029,-46.19335 -23.88961,-46.19188 -23.88898,-46.19213 -23.88796,-46.19364 -23.88839,-46.19424 -23.88754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'caruara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Castelo', 'castelo', 'sp-santos-castelo', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.38107 -23.94995,-46.38375 -23.94926,-46.38346 -23.9482,-46.3825 -23.94701,-46.38436 -23.94576,-46.38511 -23.94461,-46.38468 -23.94431,-46.38449 -23.94471,-46.38365 -23.94446,-46.38262 -23.94343,-46.38075 -23.94472,-46.3802 -23.94381,-46.37773 -23.94308,-46.37725 -23.94131,-46.37742 -23.94042,-46.3755 -23.94167,-46.37711 -23.94578,-46.37702 -23.95062,-46.38107 -23.94995)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'castelo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Centro', 'centro', 'sp-santos-centro', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32208 -23.93325,-46.32267 -23.93804,-46.32558 -23.93747,-46.32598 -23.94078,-46.32667 -23.94038,-46.32633 -23.93947,-46.32672 -23.9385,-46.32981 -23.93703,-46.3308 -23.93709,-46.33252 -23.93691,-46.3355 -23.93424,-46.333 -23.93067,-46.33086 -23.93162,-46.32203 -23.93268,-46.32208 -23.93325)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Chico de Paula', 'chico-de-paula', 'sp-santos-chico-de-paula', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35956 -23.9359,-46.36016 -23.93632,-46.36081 -23.93584,-46.36152 -23.93617,-46.36316 -23.93781,-46.36454 -23.94034,-46.36768 -23.93769,-46.36759 -23.9372,-46.37057 -23.93449,-46.37248 -23.93407,-46.37262 -23.9335,-46.37348 -23.9331,-46.37668 -23.93364,-46.37982 -23.93316,-46.37902 -23.93219,-46.37889 -23.93176,-46.37791 -23.9313,-46.3752 -23.93168,-46.37161 -23.93119,-46.37 -23.93154,-46.36881 -23.93228,-46.37009 -23.93115,-46.3719 -23.93041,-46.37486 -23.931,-46.37681 -23.92987,-46.37801 -23.93036,-46.37762 -23.92652,-46.35945 -23.92917,-46.36012 -23.92942,-46.35926 -23.93363,-46.35749 -23.93266,-46.35851 -23.93448,-46.35835 -23.93571,-46.35956 -23.9359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'chico-de-paula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Chinês', 'chines', 'sp-santos-chines', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33456 -23.93309,-46.3355 -23.93424,-46.33528 -23.93442,-46.33598 -23.93422,-46.33805 -23.93276,-46.33829 -23.93197,-46.33978 -23.93038,-46.33456 -23.93309)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'chines'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Embaré', 'embare', 'sp-santos-embare', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30859 -23.97058,-46.31012 -23.97171,-46.31592 -23.97835,-46.32171 -23.97451,-46.32011 -23.97273,-46.31965 -23.96691,-46.31821 -23.96738,-46.31767 -23.96664,-46.31893 -23.96534,-46.31829 -23.96485,-46.31937 -23.96362,-46.31872 -23.96294,-46.31653 -23.96128,-46.31183 -23.96446,-46.31082 -23.96469,-46.31051 -23.96535,-46.30583 -23.96848,-46.30859 -23.97058)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'embare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Encruzilhada', 'encruzilhada', 'sp-santos-encruzilhada', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32132 -23.95591,-46.32149 -23.95788,-46.32697 -23.95732,-46.33185 -23.95907,-46.33156 -23.95662,-46.33065 -23.94934,-46.32077 -23.95041,-46.32132 -23.95591)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'encruzilhada'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Estuário', 'estuario', 'sp-santos-estuario', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29657 -23.97746,-46.30162 -23.97401,-46.30224 -23.97095,-46.30583 -23.96848,-46.30238 -23.96587,-46.29425 -23.97574,-46.29398 -23.97911,-46.29657 -23.97746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'estuario'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Gonzaga', 'gonzaga', 'sp-santos-gonzaga', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32898 -23.96785,-46.32951 -23.97166,-46.33608 -23.96978,-46.33917 -23.96943,-46.33831 -23.96134,-46.33316 -23.95944,-46.3273 -23.95737,-46.32774 -23.95788,-46.32898 -23.96785)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'gonzaga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Guarapá', 'guarapa', 'sp-santos-guarapa', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28892 -23.90463,-46.28921 -23.90513,-46.29014 -23.90479,-46.29064 -23.90277,-46.29037 -23.9014,-46.29109 -23.90043,-46.2902 -23.89936,-46.28896 -23.89884,-46.28829 -23.89642,-46.28873 -23.8965,-46.28898 -23.89552,-46.28713 -23.89466,-46.28698 -23.88924,-46.29331 -23.88386,-46.29526 -23.88394,-46.29368 -23.88523,-46.29535 -23.88585,-46.29678 -23.88523,-46.29711 -23.88587,-46.29803 -23.88628,-46.29768 -23.89046,-46.30197 -23.89087,-46.3022 -23.89164,-46.29993 -23.89276,-46.30153 -23.89453,-46.30071 -23.89765,-46.3052 -23.89114,-46.30792 -23.88888,-46.31559 -23.88425,-46.31544 -23.88377,-46.31648 -23.8821,-46.31624 -23.88146,-46.31101 -23.87986,-46.31067 -23.87918,-46.30689 -23.88054,-46.30643 -23.88189,-46.30499 -23.88104,-46.30465 -23.88209,-46.30524 -23.88287,-46.30427 -23.8831,-46.30359 -23.88242,-46.30378 -23.88098,-46.30072 -23.88064,-46.29731 -23.87891,-46.29671 -23.87818,-46.29626 -23.87847,-46.29576 -23.87791,-46.29642 -23.87753,-46.29543 -23.87621,-46.29552 -23.87573,-46.29486 -23.87586,-46.29472 -23.87553,-46.2928 -23.87621,-46.28901 -23.87515,-46.28945 -23.87592,-46.28923 -23.87698,-46.28754 -23.87683,-46.28723 -23.87821,-46.28587 -23.87789,-46.2857 -23.87897,-46.28513 -23.87861,-46.28472 -23.88239,-46.28386 -23.88298,-46.28353 -23.88377,-46.28203 -23.8844,-46.2816 -23.88594,-46.28193 -23.88799,-46.2829 -23.88919,-46.28095 -23.88861,-46.28049 -23.888,-46.28069 -23.88749,-46.28013 -23.88733,-46.27987 -23.88816,-46.27853 -23.88787,-46.27842 -23.88726,-46.27753 -23.88723,-46.27883 -23.88982,-46.28064 -23.89135,-46.28083 -23.89268,-46.28149 -23.89289,-46.28171 -23.89402,-46.28265 -23.8943,-46.28387 -23.89617,-46.28449 -23.89827,-46.28659 -23.89955,-46.28902 -23.90182,-46.28832 -23.90309,-46.28892 -23.90463)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'guarapa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ilha Barnabé', 'ilha-barnabe', 'sp-santos-ilha-barnabe', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31589 -23.91854,-46.31549 -23.91872,-46.31544 -23.91793,-46.3145 -23.91806,-46.3104 -23.91986,-46.3104 -23.92024,-46.31174 -23.92101,-46.31209 -23.92447,-46.31634 -23.9244,-46.31633 -23.92534,-46.32278 -23.92531,-46.3229 -23.92426,-46.3223 -23.92359,-46.32141 -23.92101,-46.31595 -23.91963,-46.31635 -23.91926,-46.32146 -23.92045,-46.32223 -23.9213,-46.32266 -23.92285,-46.32678 -23.9245,-46.32781 -23.92533,-46.32838 -23.92539,-46.33111 -23.92415,-46.33296 -23.92238,-46.33326 -23.92227,-46.33315 -23.92165,-46.33439 -23.92047,-46.33535 -23.91868,-46.3328 -23.91789,-46.33043 -23.91864,-46.32937 -23.91858,-46.32702 -23.91594,-46.32593 -23.91281,-46.32617 -23.91114,-46.32683 -23.90999,-46.32935 -23.90746,-46.33052 -23.90682,-46.3328 -23.90702,-46.33291 -23.90621,-46.33209 -23.90498,-46.32634 -23.90501,-46.323 -23.90658,-46.32276 -23.90733,-46.32201 -23.90784,-46.32011 -23.90797,-46.31939 -23.90859,-46.31851 -23.90842,-46.3155 -23.90929,-46.31514 -23.91122,-46.31551 -23.91174,-46.31803 -23.91265,-46.3185 -23.91314,-46.31902 -23.91626,-46.31841 -23.91731,-46.31632 -23.91797,-46.31589 -23.91854)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ilha-barnabe'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ilhéu Alto', 'ilheu-alto', 'sp-santos-ilheu-alto', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37723 -23.93359,-46.37303 -23.93322,-46.37236 -23.93412,-46.37408 -23.93521,-46.3774 -23.93687,-46.37783 -23.93626,-46.37859 -23.93633,-46.37864 -23.93569,-46.37919 -23.93513,-46.38077 -23.93528,-46.38075 -23.93454,-46.37935 -23.93332,-46.37723 -23.93359)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ilheu-alto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Iriri', 'iriri', 'sp-santos-iriri', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.20616 -23.8834,-46.20523 -23.88509,-46.20505 -23.88624,-46.20562 -23.88637,-46.20447 -23.88802,-46.20352 -23.88831,-46.20308 -23.88888,-46.20345 -23.89103,-46.20306 -23.89134,-46.20172 -23.89109,-46.20157 -23.89145,-46.20327 -23.89396,-46.20407 -23.89393,-46.20366 -23.89306,-46.20424 -23.89233,-46.20729 -23.89092,-46.20779 -23.89223,-46.20682 -23.89304,-46.20746 -23.89429,-46.20692 -23.89595,-46.20612 -23.89631,-46.208 -23.89646,-46.2091 -23.89744,-46.2093 -23.89824,-46.2104 -23.89866,-46.21086 -23.89953,-46.21157 -23.89976,-46.2121 -23.90068,-46.21168 -23.90127,-46.21158 -23.90287,-46.21216 -23.90286,-46.21412 -23.90153,-46.21433 -23.90056,-46.21402 -23.89948,-46.21404 -23.89812,-46.21484 -23.89684,-46.21466 -23.89603,-46.21225 -23.89514,-46.21127 -23.89382,-46.21119 -23.89221,-46.21203 -23.89088,-46.21293 -23.89059,-46.21281 -23.89002,-46.21334 -23.88976,-46.21303 -23.88878,-46.21121 -23.8881,-46.21166 -23.88733,-46.21106 -23.88645,-46.2106 -23.88444,-46.2109 -23.88364,-46.21004 -23.88365,-46.20999 -23.88319,-46.20928 -23.88281,-46.20877 -23.88391,-46.20616 -23.8834)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'iriri'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Jabaquara', 'jabaquara', 'sp-santos-jabaquara', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33858 -23.94026,-46.33737 -23.94072,-46.33722 -23.94034,-46.33629 -23.94008,-46.33608 -23.93939,-46.33534 -23.9394,-46.33533 -23.93911,-46.33388 -23.93971,-46.33581 -23.94685,-46.33805 -23.94829,-46.34348 -23.94772,-46.3419 -23.94651,-46.34156 -23.9458,-46.34256 -23.9452,-46.34302 -23.94395,-46.34364 -23.94392,-46.34436 -23.94322,-46.34218 -23.942,-46.34248 -23.94117,-46.34196 -23.94018,-46.34129 -23.93978,-46.33981 -23.93953,-46.33858 -23.94026)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'jabaquara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'José Menino', 'jose-menino', 'sp-santos-jose-menino', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3508 -23.97162,-46.35156 -23.97163,-46.35273 -23.97236,-46.35405 -23.97136,-46.35513 -23.97107,-46.35611 -23.96882,-46.35586 -23.96813,-46.35616 -23.96813,-46.35629 -23.96718,-46.3567 -23.96729,-46.35706 -23.96603,-46.35577 -23.96627,-46.35532 -23.96734,-46.35552 -23.9678,-46.3543 -23.96753,-46.35364 -23.96677,-46.35367 -23.96609,-46.34659 -23.96323,-46.34535 -23.96312,-46.34561 -23.96906,-46.3496 -23.969,-46.34965 -23.97216,-46.35047 -23.97244,-46.3508 -23.97162)),((-46.35263 -23.975,-46.35365 -23.97459,-46.35341 -23.97386,-46.35206 -23.97301,-46.35136 -23.97319,-46.35263 -23.975)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'jose-menino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Macuco', 'macuco', 'sp-santos-macuco', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.30956 -23.96599,-46.31082 -23.96469,-46.31183 -23.96446,-46.32149 -23.95788,-46.32077 -23.95041,-46.31817 -23.9506,-46.31479 -23.9509,-46.31289 -23.95204,-46.31292 -23.95254,-46.31168 -23.95265,-46.31206 -23.95667,-46.30956 -23.95686,-46.30885 -23.95774,-46.30907 -23.96071,-46.30638 -23.9609,-46.30234 -23.96585,-46.30583 -23.96848,-46.30956 -23.96599)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'macuco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Marapé', 'marape', 'sp-santos-marape', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34623 -23.95044,-46.34358 -23.94933,-46.34323 -23.94868,-46.3439 -23.94886,-46.34415 -23.9484,-46.34326 -23.94763,-46.33813 -23.94834,-46.34397 -23.95214,-46.34535 -23.96312,-46.34659 -23.96323,-46.35367 -23.96609,-46.35008 -23.96223,-46.35018 -23.96189,-46.35006 -23.95957,-46.3514 -23.95747,-46.35119 -23.95726,-46.35302 -23.95509,-46.35287 -23.95356,-46.34997 -23.95212,-46.35012 -23.95191,-46.34934 -23.95121,-46.34729 -23.9503,-46.34623 -23.95044)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'marape'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Monte Cabrão', 'monte-cabrao', 'sp-santos-monte-cabrao', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.28488 -23.91015,-46.2846 -23.90974,-46.28319 -23.90997,-46.28245 -23.90933,-46.2824 -23.91034,-46.2761 -23.91038,-46.27605 -23.91225,-46.27747 -23.91307,-46.27874 -23.91609,-46.28047 -23.91686,-46.28058 -23.91848,-46.2812 -23.91944,-46.28538 -23.9209,-46.28694 -23.92137,-46.28905 -23.91563,-46.28758 -23.91466,-46.2875 -23.9113,-46.28713 -23.91167,-46.28632 -23.91142,-46.28488 -23.91015)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'monte-cabrao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Monte Serrat', 'monte-serrat', 'sp-santos-monte-serrat', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32658 -23.93975,-46.32667 -23.94038,-46.32617 -23.9409,-46.32688 -23.94154,-46.33177 -23.94201,-46.3338 -23.94159,-46.33394 -23.94205,-46.33437 -23.94208,-46.33388 -23.93971,-46.33337 -23.93947,-46.33309 -23.93851,-46.33205 -23.93771,-46.33212 -23.93727,-46.32995 -23.937,-46.32672 -23.9385,-46.32633 -23.93947,-46.32658 -23.93975)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'monte-serrat'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Cachoeira', 'morro-cachoeira', 'sp-santos-morro-cachoeira', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35793 -23.94402,-46.35865 -23.94648,-46.36044 -23.94887,-46.36171 -23.94977,-46.36191 -23.95089,-46.36294 -23.95264,-46.36575 -23.95259,-46.36513 -23.95174,-46.36511 -23.95124,-46.36551 -23.95108,-46.36429 -23.94862,-46.36317 -23.94752,-46.36226 -23.94812,-46.36099 -23.94765,-46.35941 -23.94597,-46.35962 -23.94473,-46.36257 -23.94401,-46.35824 -23.94204,-46.3575 -23.94269,-46.35793 -23.94402)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-cachoeira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Caneleira', 'morro-caneleira', 'sp-santos-morro-caneleira', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36073 -23.94078,-46.36261 -23.94102,-46.36244 -23.94055,-46.36443 -23.94016,-46.36048 -23.93764,-46.35973 -23.9382,-46.35964 -23.93926,-46.35858 -23.93885,-46.35832 -23.93986,-46.35711 -23.94129,-46.36257 -23.94401,-46.3626 -23.94311,-46.36181 -23.94159,-46.36111 -23.94147,-46.36073 -23.94078)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-caneleira'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Chico de Paula', 'morro-chico-de-paula', 'sp-santos-morro-chico-de-paula', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.355 -23.93373,-46.35384 -23.93468,-46.35377 -23.93515,-46.35298 -23.93528,-46.35272 -23.93528,-46.35321 -23.93706,-46.35357 -23.93701,-46.35411 -23.93835,-46.35655 -23.9361,-46.35694 -23.93291,-46.35667 -23.93273,-46.355 -23.93373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-chico-de-paula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Embaré', 'morro-embare', 'sp-santos-morro-embare', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35721 -23.95373,-46.35579 -23.95434,-46.35548 -23.95493,-46.35591 -23.95757,-46.35722 -23.95875,-46.35814 -23.95903,-46.35986 -23.95902,-46.36239 -23.95263,-46.36013 -23.95231,-46.35721 -23.95373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-embare'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Fontana', 'morro-fontana', 'sp-santos-morro-fontana', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33578 -23.93836,-46.33585 -23.93801,-46.33533 -23.93782,-46.33362 -23.93763,-46.33337 -23.93618,-46.33171 -23.93723,-46.33212 -23.93727,-46.33205 -23.93771,-46.33339 -23.93909,-46.33338 -23.93959,-46.33375 -23.93979,-46.33533 -23.93911,-46.33534 -23.9394,-46.33608 -23.93939,-46.33629 -23.94008,-46.33737 -23.94043,-46.33652 -23.93997,-46.33578 -23.93836)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-fontana'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Jabaquara', 'morro-jabaquara', 'sp-santos-morro-jabaquara', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34384 -23.94154,-46.34359 -23.9409,-46.34405 -23.94036,-46.34353 -23.9402,-46.34224 -23.9382,-46.33928 -23.93874,-46.33929 -23.93957,-46.33751 -23.9403,-46.33737 -23.94072,-46.33858 -23.94026,-46.33981 -23.93953,-46.34129 -23.93978,-46.34196 -23.94018,-46.34248 -23.94117,-46.34218 -23.942,-46.34436 -23.94322,-46.34364 -23.94392,-46.34302 -23.94395,-46.34242 -23.94535,-46.34161 -23.94556,-46.3419 -23.94651,-46.34348 -23.94772,-46.34632 -23.94726,-46.34625 -23.94661,-46.3454 -23.94604,-46.34575 -23.94268,-46.34384 -23.94154)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-jabaquara'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro José Menino', 'morro-jose-menino', 'sp-santos-morro-jose-menino', true, 35)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35567 -23.96659,-46.35577 -23.96627,-46.35706 -23.96603,-46.35986 -23.95902,-46.35777 -23.95904,-46.35623 -23.95797,-46.35582 -23.96022,-46.35617 -23.96101,-46.35527 -23.96336,-46.354 -23.96449,-46.35311 -23.96518,-46.35385 -23.96715,-46.35552 -23.9678,-46.35532 -23.96734,-46.35567 -23.96659)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-jose-menino'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Marapé', 'morro-marape', 'sp-santos-morro-marape', true, 36)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34934 -23.95121,-46.35012 -23.95191,-46.34997 -23.95212,-46.35287 -23.95356,-46.35302 -23.95509,-46.35119 -23.95726,-46.3514 -23.95747,-46.351 -23.95814,-46.35076 -23.9584,-46.35299 -23.95913,-46.35591 -23.95757,-46.35548 -23.95493,-46.35579 -23.95434,-46.35721 -23.95373,-46.35543 -23.9529,-46.35542 -23.95203,-46.35516 -23.95212,-46.35474 -23.95115,-46.35202 -23.951,-46.34632 -23.94726,-46.34348 -23.94772,-46.34417 -23.94863,-46.34323 -23.94868,-46.34358 -23.94933,-46.34591 -23.95045,-46.34729 -23.9503,-46.34934 -23.95121)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-marape'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Nova Cintra', 'morro-nova-cintra', 'sp-santos-morro-nova-cintra', true, 37)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35053 -23.94124,-46.34923 -23.94081,-46.34912 -23.9414,-46.34861 -23.94116,-46.34794 -23.94178,-46.34748 -23.94167,-46.34514 -23.94065,-46.34457 -23.93972,-46.34359 -23.9409,-46.34388 -23.94161,-46.34575 -23.94268,-46.3454 -23.94604,-46.34625 -23.94661,-46.34632 -23.94726,-46.35202 -23.951,-46.35474 -23.95115,-46.35516 -23.95212,-46.35542 -23.95203,-46.35543 -23.9529,-46.35721 -23.95373,-46.36013 -23.95231,-46.36294 -23.95264,-46.36191 -23.95089,-46.36195 -23.95011,-46.35999 -23.94834,-46.35801 -23.94513,-46.3575 -23.94269,-46.35824 -23.94204,-46.35545 -23.94029,-46.35555 -23.93983,-46.35432 -23.93907,-46.35207 -23.93952,-46.35211 -23.94001,-46.35053 -23.94124)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-nova-cintra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Pacheco', 'morro-pacheco', 'sp-santos-morro-pacheco', true, 38)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33781 -23.93295,-46.33675 -23.93365,-46.33928 -23.93536,-46.34062 -23.93488,-46.34144 -23.93501,-46.34174 -23.93364,-46.34058 -23.93263,-46.33985 -23.93048,-46.33829 -23.93197,-46.33781 -23.93295)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-pacheco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Penha', 'morro-penha', 'sp-santos-morro-penha', true, 39)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34587 -23.93163,-46.3461 -23.93129,-46.34523 -23.93095,-46.34594 -23.93004,-46.34405 -23.92963,-46.3424 -23.92994,-46.34157 -23.93105,-46.34112 -23.93108,-46.34045 -23.93021,-46.33985 -23.93048,-46.34043 -23.93167,-46.34058 -23.93263,-46.34183 -23.93375,-46.34145 -23.93433,-46.3417 -23.93507,-46.3428 -23.93429,-46.34416 -23.93446,-46.34549 -23.9332,-46.34494 -23.93252,-46.34587 -23.93163)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-penha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Saboó', 'morro-saboo', 'sp-santos-morro-saboo', true, 40)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3417 -23.93507,-46.34332 -23.9361,-46.34327 -23.9364,-46.34368 -23.93633,-46.34524 -23.93885,-46.34755 -23.9393,-46.35174 -23.93925,-46.35227 -23.9378,-46.35377 -23.93751,-46.35357 -23.93701,-46.35321 -23.93706,-46.35272 -23.93528,-46.35178 -23.93553,-46.35084 -23.93637,-46.35 -23.93566,-46.34868 -23.93537,-46.34733 -23.93641,-46.34616 -23.93644,-46.34539 -23.93572,-46.3457 -23.9353,-46.34493 -23.93419,-46.34504 -23.93358,-46.34416 -23.93446,-46.3428 -23.93429,-46.3417 -23.93507)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-saboo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Santa Maria', 'morro-santa-maria', 'sp-santos-morro-santa-maria', true, 41)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35854 -23.93924,-46.35877 -23.93878,-46.35976 -23.93917,-46.35973 -23.9382,-46.36048 -23.93764,-46.36443 -23.94016,-46.36316 -23.93781,-46.36152 -23.93617,-46.36081 -23.93584,-46.36016 -23.93632,-46.35835 -23.93571,-46.35843 -23.9344,-46.35746 -23.93322,-46.35672 -23.93296,-46.35655 -23.9361,-46.35373 -23.93901,-46.35514 -23.93953,-46.35555 -23.93983,-46.35545 -23.94029,-46.35711 -23.94129,-46.35854 -23.93924)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro Santa Terezinha', 'morro-santa-terezinha', 'sp-santos-morro-santa-terezinha', true, 42)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35076 -23.9584,-46.34996 -23.96009,-46.35008 -23.96223,-46.35311 -23.96518,-46.35527 -23.96336,-46.35617 -23.96101,-46.35582 -23.96022,-46.35623 -23.95797,-46.35591 -23.95757,-46.35299 -23.95913,-46.35076 -23.9584)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Morro São Bento', 'morro-sao-bento', 'sp-santos-morro-sao-bento', true, 43)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33585 -23.93801,-46.33575 -23.93881,-46.33652 -23.93997,-46.33765 -23.94033,-46.33929 -23.93957,-46.33928 -23.93874,-46.34224 -23.9382,-46.34353 -23.9402,-46.34405 -23.94036,-46.34483 -23.93955,-46.34542 -23.93953,-46.34432 -23.93883,-46.34504 -23.93865,-46.34368 -23.93633,-46.34327 -23.9364,-46.34332 -23.9361,-46.34115 -23.93493,-46.33928 -23.93536,-46.33675 -23.93365,-46.33528 -23.93442,-46.33337 -23.93618,-46.33375 -23.93774,-46.33585 -23.93801)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'morro-sao-bento'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Nossa Senhora das Neves', 'nossa-senhora-das-neves', 'sp-santos-nossa-senhora-das-neves', true, 44)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3212 -23.88028,-46.31964 -23.88178,-46.31594 -23.88404,-46.31665 -23.88487,-46.31708 -23.88421,-46.31799 -23.88511,-46.31906 -23.88503,-46.32053 -23.88562,-46.3215 -23.88692,-46.32445 -23.8879,-46.32522 -23.88944,-46.32717 -23.89052,-46.32943 -23.89086,-46.33079 -23.89242,-46.33111 -23.89446,-46.3304 -23.89517,-46.32764 -23.89653,-46.32803 -23.89942,-46.32895 -23.90213,-46.32794 -23.90443,-46.33081 -23.90375,-46.33198 -23.90182,-46.33189 -23.90133,-46.33278 -23.90084,-46.33288 -23.90147,-46.33329 -23.90166,-46.33805 -23.90175,-46.34145 -23.90312,-46.34259 -23.90279,-46.344 -23.90296,-46.34623 -23.90414,-46.34797 -23.90565,-46.34757 -23.90593,-46.3485 -23.9061,-46.3476 -23.90645,-46.348 -23.90699,-46.34963 -23.90753,-46.34972 -23.90613,-46.3472 -23.90357,-46.34595 -23.90314,-46.34542 -23.90262,-46.34567 -23.90225,-46.34478 -23.90181,-46.34464 -23.90263,-46.34357 -23.90261,-46.34254 -23.90205,-46.34156 -23.90268,-46.34045 -23.90224,-46.34018 -23.90244,-46.33915 -23.90202,-46.33869 -23.90134,-46.3372 -23.90101,-46.33694 -23.90047,-46.33802 -23.89991,-46.3384 -23.89984,-46.33844 -23.89905,-46.33946 -23.89884,-46.33994 -23.89812,-46.34007 -23.89663,-46.33922 -23.89478,-46.34004 -23.89262,-46.33974 -23.89248,-46.34036 -23.8924,-46.34031 -23.8915,-46.34155 -23.89119,-46.34092 -23.89069,-46.34098 -23.88928,-46.34054 -23.8894,-46.33986 -23.88887,-46.33978 -23.8882,-46.33872 -23.88859,-46.339 -23.88808,-46.33792 -23.88813,-46.33648 -23.88707,-46.33376 -23.88866,-46.33253 -23.88851,-46.32673 -23.88536,-46.32585 -23.8852,-46.3333 -23.88402,-46.33382 -23.88344,-46.33366 -23.88287,-46.33396 -23.88256,-46.33368 -23.88247,-46.3344 -23.88177,-46.33419 -23.88137,-46.33317 -23.88139,-46.33236 -23.88049,-46.33227 -23.87891,-46.33193 -23.87908,-46.33175 -23.8786,-46.33248 -23.87847,-46.33245 -23.87762,-46.33391 -23.87609,-46.33317 -23.87576,-46.33273 -23.87612,-46.3319 -23.87588,-46.33122 -23.87675,-46.32686 -23.87702,-46.32342 -23.87577,-46.32271 -23.87652,-46.32187 -23.87927,-46.3212 -23.88028)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'nossa-senhora-das-neves'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Outeirinho', 'outeirinho', 'sp-santos-outeirinho', true, 45)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.307 -23.95691,-46.31206 -23.95667,-46.31168 -23.95265,-46.31292 -23.95254,-46.31289 -23.95204,-46.31479 -23.9509,-46.31817 -23.9506,-46.31728 -23.94128,-46.31759 -23.94123,-46.31728 -23.93996,-46.31683 -23.94002,-46.31624 -23.93831,-46.31492 -23.93711,-46.31389 -23.93697,-46.31168 -23.95004,-46.307 -23.95691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'outeirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Paquetá', 'paqueta', 'sp-santos-paqueta', true, 46)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32101 -23.9384,-46.32267 -23.93804,-46.32203 -23.93268,-46.31575 -23.93478,-46.31552 -23.93589,-46.31649 -23.93931,-46.32101 -23.9384)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'paqueta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Piaçaguera', 'piacaguera', 'sp-santos-piacaguera', true, 47)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37269 -23.90191,-46.37279 -23.89984,-46.37348 -23.89899,-46.37385 -23.89325,-46.37208 -23.89034,-46.37096 -23.89038,-46.36944 -23.89108,-46.36695 -23.89435,-46.36654 -23.89669,-46.36695 -23.89822,-46.3684 -23.90008,-46.36843 -23.90234,-46.36914 -23.90272,-46.37269 -23.90191)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'piacaguera'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Piratininga', 'piratininga', 'sp-santos-piratininga', true, 48)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.39134 -23.92721,-46.39564 -23.9251,-46.39331 -23.92429,-46.38712 -23.92515,-46.38492 -23.92552,-46.38511 -23.92679,-46.39074 -23.92751,-46.39134 -23.92721)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'piratininga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Pompéia', 'pompeia', 'sp-santos-pompeia', true, 49)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33897 -23.96686,-46.33917 -23.96943,-46.34561 -23.96906,-46.34547 -23.96419,-46.3442 -23.96379,-46.33831 -23.96134,-46.33897 -23.96686)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'pompeia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Ponta da Praia', 'ponta-da-praia', 'sp-santos-ponta-da-praia', true, 50)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29532 -23.9865,-46.29459 -23.9876,-46.3028 -23.99166,-46.3039 -23.99163,-46.30537 -23.99137,-46.30779 -23.98978,-46.30952 -23.9843,-46.30972 -23.98408,-46.29881 -23.97591,-46.29398 -23.97911,-46.29398 -23.98069,-46.29532 -23.9865)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'ponta-da-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Alamoa', 'porto-alamoa', 'sp-santos-porto-alamoa', true, 51)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34571 -23.92263,-46.34793 -23.92272,-46.34879 -23.92664,-46.36227 -23.92432,-46.3624 -23.92578,-46.36315 -23.92511,-46.37193 -23.9238,-46.38077 -23.9225,-46.38059 -23.91978,-46.37741 -23.91738,-46.37615 -23.91741,-46.37588 -23.91676,-46.37424 -23.91723,-46.37374 -23.91812,-46.37144 -23.91992,-46.36299 -23.92171,-46.35839 -23.92334,-46.35702 -23.9229,-46.3564 -23.92017,-46.34571 -23.92201,-46.34571 -23.92263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-alamoa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Macuco', 'porto-macuco', 'sp-santos-porto-macuco', true, 52)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.307 -23.95691,-46.30502 -23.95994,-46.29343 -23.97412,-46.29468 -23.97519,-46.30228 -23.96593,-46.30638 -23.9609,-46.30907 -23.96071,-46.30885 -23.95774,-46.30956 -23.95686,-46.307 -23.95691)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-macuco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Paquetá', 'porto-paqueta', 'sp-santos-porto-paqueta', true, 53)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31389 -23.93697,-46.31492 -23.93711,-46.31595 -23.93818,-46.31552 -23.93589,-46.31575 -23.93478,-46.32044 -23.93306,-46.32337 -23.93239,-46.32691 -23.93226,-46.32665 -23.93176,-46.32101 -23.93227,-46.31534 -23.93426,-46.31428 -23.93465,-46.31389 -23.93697)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-paqueta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Ponta da Praia', 'porto-ponta-da-praia', 'sp-santos-porto-ponta-da-praia', true, 54)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.29459 -23.9876,-46.29532 -23.9865,-46.29393 -23.97971,-46.29407 -23.97617,-46.29468 -23.97519,-46.29332 -23.97424,-46.2933 -23.97524,-46.29179 -23.97646,-46.29079 -23.97975,-46.29191 -23.98517,-46.2929 -23.98498,-46.29324 -23.98614,-46.29376 -23.98609,-46.29352 -23.98637,-46.29384 -23.98695,-46.29427 -23.98664,-46.29459 -23.9876)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-ponta-da-praia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Saboó', 'porto-saboo', 'sp-santos-porto-saboo', true, 55)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34571 -23.92263,-46.34384 -23.92291,-46.34302 -23.92377,-46.34225 -23.92383,-46.34262 -23.92438,-46.33558 -23.92694,-46.3348 -23.92858,-46.33436 -23.92875,-46.33504 -23.93049,-46.33934 -23.9294,-46.33985 -23.93048,-46.34192 -23.92937,-46.34416 -23.92942,-46.3458 -23.92972,-46.34771 -23.93073,-46.34961 -23.93069,-46.34793 -23.92272,-46.34571 -23.92263)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-saboo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Porto Valongo', 'porto-valongo', 'sp-santos-porto-valongo', true, 56)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32665 -23.93176,-46.32691 -23.93226,-46.33086 -23.93162,-46.33249 -23.93098,-46.33463 -23.92981,-46.33436 -23.92875,-46.3313 -23.92808,-46.33254 -23.92999,-46.32951 -23.93117,-46.32665 -23.93176)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'porto-valongo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Quilombo', 'quilombo', 'sp-santos-quilombo', true, 57)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.37531 -23.8697,-46.37483 -23.86818,-46.3711 -23.86606,-46.36987 -23.86463,-46.36894 -23.86177,-46.3695 -23.85982,-46.36733 -23.85737,-46.36641 -23.85761,-46.36111 -23.85718,-46.35957 -23.86029,-46.36 -23.8637,-46.36275 -23.86873,-46.36398 -23.86929,-46.36567 -23.86942,-46.36563 -23.881,-46.36603 -23.88164,-46.36806 -23.88229,-46.37271 -23.88208,-46.37443 -23.88049,-46.37444 -23.87857,-46.37211 -23.87455,-46.37135 -23.8742,-46.3708 -23.871,-46.37113 -23.87071,-46.37166 -23.87104,-46.37305 -23.87043,-46.37422 -23.87054,-46.37531 -23.8697)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'quilombo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Rádio Clube', 'radio-clube', 'sp-santos-radio-clube', true, 58)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3854 -23.94398,-46.38882 -23.94349,-46.39154 -23.94142,-46.39162 -23.94043,-46.38611 -23.93599,-46.38301 -23.93513,-46.3819 -23.93602,-46.38072 -23.9368,-46.38124 -23.93779,-46.37742 -23.94042,-46.37762 -23.94286,-46.37848 -23.94347,-46.3802 -23.94381,-46.38075 -23.94472,-46.38262 -23.94343,-46.38346 -23.94436,-46.38449 -23.94471,-46.38468 -23.94431,-46.38511 -23.94461,-46.3854 -23.94398)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'radio-clube'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Saboó', 'saboo', 'sp-santos-saboo', true, 59)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.355 -23.93373,-46.35667 -23.93273,-46.35846 -23.93436,-46.35526 -23.92989,-46.34852 -23.93079,-46.34736 -23.93062,-46.3458 -23.92972,-46.34361 -23.92935,-46.34192 -23.92937,-46.3404 -23.93009,-46.34125 -23.93108,-46.3424 -23.92994,-46.34405 -23.92963,-46.34543 -23.92986,-46.346 -23.93016,-46.34528 -23.93066,-46.3456 -23.93105,-46.3461 -23.93129,-46.34496 -23.93248,-46.34552 -23.93307,-46.34493 -23.93419,-46.3457 -23.9353,-46.34539 -23.93572,-46.34616 -23.93644,-46.34733 -23.93641,-46.34868 -23.93537,-46.35 -23.93566,-46.35084 -23.93637,-46.35211 -23.93524,-46.35377 -23.93515,-46.35384 -23.93468,-46.355 -23.93373)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'saboo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Santa Maria', 'santa-maria', 'sp-santos-santa-maria', true, 60)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36971 -23.94561,-46.37261 -23.94363,-46.37188 -23.9428,-46.372 -23.94223,-46.37419 -23.94086,-46.37034 -23.93601,-46.3696 -23.93547,-46.36934 -23.93573,-46.36759 -23.9372,-46.36768 -23.93769,-46.36459 -23.9403,-46.36917 -23.94601,-46.36971 -23.94561)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'São Jorge', 'sao-jorge', 'sp-santos-sao-jorge', true, 61)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.36504 -23.95011,-46.36552 -23.95114,-46.36517 -23.95115,-46.36513 -23.95174,-46.36575 -23.95259,-46.37344 -23.95128,-46.36917 -23.94601,-46.36807 -23.94467,-46.36383 -23.94684,-46.36324 -23.94784,-46.36412 -23.94828,-46.36504 -23.95011)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'sao-jorge'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'São Manoel', 'sao-manoel', 'sp-santos-sao-manoel', true, 62)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.3838 -23.93049,-46.38553 -23.92942,-46.38922 -23.92891,-46.39074 -23.92751,-46.38223 -23.92647,-46.37762 -23.92652,-46.37798 -23.92926,-46.37813 -23.93061,-46.38122 -23.93197,-46.38182 -23.93377,-46.38271 -23.93485,-46.38344 -23.93424,-46.38373 -23.93326,-46.38347 -23.93255,-46.38408 -23.93123,-46.3838 -23.93049)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'sao-manoel'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Trindade', 'trindade', 'sp-santos-trindade', true, 63)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.26198 -23.92095,-46.26252 -23.91969,-46.26382 -23.91835,-46.26567 -23.91771,-46.26718 -23.9178,-46.26856 -23.91717,-46.26841 -23.91676,-46.26657 -23.91601,-46.26568 -23.91488,-46.26517 -23.91479,-46.26544 -23.91422,-46.26484 -23.91334,-46.26575 -23.91219,-46.26434 -23.9121,-46.26439 -23.91138,-46.26353 -23.91123,-46.26302 -23.91045,-46.26269 -23.90807,-46.26441 -23.90555,-46.26378 -23.90505,-46.26399 -23.90452,-46.26611 -23.90409,-46.26931 -23.90119,-46.27177 -23.90252,-46.27312 -23.90264,-46.27358 -23.90308,-46.27281 -23.90366,-46.27215 -23.90503,-46.27031 -23.90421,-46.26954 -23.90448,-46.26919 -23.90735,-46.2714 -23.90846,-46.27174 -23.90805,-46.27258 -23.90816,-46.27475 -23.90562,-46.2761 -23.906,-46.27648 -23.90684,-46.27696 -23.90671,-46.27651 -23.9049,-46.27989 -23.90389,-46.28195 -23.90213,-46.28217 -23.90165,-46.28101 -23.90073,-46.28185 -23.90026,-46.28135 -23.89953,-46.28121 -23.89792,-46.28039 -23.89632,-46.27908 -23.89555,-46.27983 -23.89473,-46.27881 -23.8932,-46.27473 -23.89354,-46.27297 -23.89188,-46.27164 -23.89161,-46.26296 -23.89404,-46.26197 -23.89459,-46.26034 -23.89717,-46.25857 -23.89832,-46.25089 -23.90036,-46.24903 -23.90044,-46.24802 -23.90011,-46.24776 -23.90264,-46.23821 -23.90275,-46.23611 -23.90611,-46.23598 -23.90688,-46.23663 -23.90813,-46.23875 -23.91002,-46.24007 -23.90997,-46.24267 -23.90879,-46.2465 -23.90902,-46.2461 -23.90745,-46.24375 -23.90741,-46.24351 -23.90693,-46.24376 -23.90611,-46.24448 -23.90633,-46.24495 -23.90597,-46.24448 -23.90506,-46.24531 -23.90454,-46.2462 -23.90496,-46.24684 -23.9037,-46.24747 -23.9034,-46.24949 -23.90317,-46.25155 -23.90359,-46.253 -23.90523,-46.25432 -23.90863,-46.25405 -23.91003,-46.25235 -23.91058,-46.25232 -23.91106,-46.25312 -23.91208,-46.25204 -23.91321,-46.25163 -23.91317,-46.24968 -23.91114,-46.24994 -23.90953,-46.2494 -23.91068,-46.24957 -23.91165,-46.24759 -23.912,-46.24687 -23.9126,-46.24779 -23.91377,-46.24789 -23.91525,-46.24857 -23.91699,-46.25047 -23.91796,-46.25261 -23.91633,-46.25263 -23.91478,-46.25375 -23.91363,-46.25336 -23.91288,-46.25382 -23.91246,-46.25354 -23.91126,-46.25439 -23.91111,-46.2566 -23.91276,-46.25719 -23.91104,-46.25844 -23.91048,-46.25835 -23.90969,-46.25754 -23.90918,-46.25764 -23.9084,-46.25712 -23.90774,-46.25742 -23.90697,-46.25696 -23.90654,-46.25744 -23.90594,-46.25814 -23.90615,-46.2581 -23.90553,-46.25915 -23.90564,-46.25943 -23.90605,-46.25882 -23.90641,-46.25873 -23.90716,-46.25927 -23.90791,-46.25908 -23.90841,-46.25983 -23.90931,-46.25973 -23.91013,-46.26078 -23.91052,-46.26001 -23.91223,-46.26071 -23.91282,-46.26101 -23.91369,-46.26056 -23.91413,-46.25893 -23.91447,-46.2582 -23.91551,-46.25668 -23.9161,-46.25631 -23.91673,-46.25677 -23.91807,-46.25609 -23.91873,-46.25862 -23.91959,-46.25974 -23.91949,-46.26198 -23.92095)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'trindade'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Valongo', 'valongo', 'sp-santos-valongo', true, 64)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33463 -23.92981,-46.33301 -23.93072,-46.33456 -23.93309,-46.33723 -23.93177,-46.33986 -23.93035,-46.33934 -23.9294,-46.33504 -23.93049,-46.33463 -23.92981)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'valongo'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Belmiro', 'vila-belmiro', 'sp-santos-vila-belmiro', true, 65)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.33212 -23.95255,-46.34436 -23.95514,-46.34397 -23.95214,-46.34248 -23.95105,-46.33813 -23.94834,-46.33065 -23.94934,-46.33106 -23.95233,-46.33212 -23.95255)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-belmiro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Haddad', 'vila-haddad', 'sp-santos-vila-haddad', true, 66)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.35526 -23.92989,-46.35749 -23.93266,-46.35926 -23.93363,-46.35963 -23.93169,-46.36012 -23.92942,-46.35945 -23.92917,-46.35526 -23.92989)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-haddad'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Hayden', 'vila-hayden', 'sp-santos-vila-hayden', true, 67)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31893 -23.96534,-46.31767 -23.96664,-46.31821 -23.96738,-46.31964 -23.96687,-46.31937 -23.96362,-46.31829 -23.96485,-46.31893 -23.96534)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-hayden'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Matias', 'vila-matias', 'sp-santos-vila-matias', true, 68)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.32713 -23.94977,-46.33813 -23.94834,-46.33581 -23.94685,-46.33475 -23.94249,-46.33394 -23.94205,-46.3338 -23.94159,-46.33177 -23.94201,-46.32888 -23.94182,-46.32667 -23.94148,-46.32598 -23.94078,-46.3263 -23.94342,-46.32518 -23.94357,-46.32308 -23.94374,-46.32019 -23.94275,-46.31741 -23.94289,-46.31817 -23.9506,-46.32713 -23.94977)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-matias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Nova', 'vila-nova', 'sp-santos-vila-nova', true, 69)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.31729 -23.94209,-46.31741 -23.94289,-46.32019 -23.94275,-46.32308 -23.94374,-46.3263 -23.94342,-46.32558 -23.93747,-46.31649 -23.93931,-46.31683 -23.94002,-46.31728 -23.93996,-46.31759 -23.94123,-46.31718 -23.94129,-46.31729 -23.94209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-nova'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'Santos', 'santos', 'Vila Progresso', 'vila-progresso', 'sp-santos-vila-progresso', true, 70)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'santos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.34923 -23.94081,-46.35053 -23.94124,-46.35211 -23.94001,-46.35207 -23.93952,-46.35373 -23.93901,-46.35411 -23.93835,-46.35377 -23.93751,-46.35227 -23.9378,-46.35174 -23.93925,-46.34666 -23.93918,-46.34504 -23.93865,-46.34432 -23.93883,-46.34542 -23.93953,-46.34458 -23.93969,-46.34514 -23.94065,-46.34748 -23.94167,-46.34794 -23.94178,-46.34861 -23.94116,-46.34912 -23.9414,-46.34923 -23.94081)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'santos' AND n.slug = 'vila-progresso'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São Bernardo do Campo (3548708) — 34 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-bernardo-do-campo', 'São Bernardo do Campo', '/maps/sp-sao-bernardo-do-campo.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Alto da Serra', 'alto-da-serra', 'sp-sao-bernardo-do-campo-alto-da-serra', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.44417 -23.83012,-46.44387 -23.8307,-46.44144 -23.82986,-46.44023 -23.83105,-46.43883 -23.83136,-46.44099 -23.83332,-46.43939 -23.83322,-46.44011 -23.83423,-46.44116 -23.83487,-46.4411 -23.8357,-46.44195 -23.83712,-46.44206 -23.83913,-46.44386 -23.841,-46.4426 -23.8417,-46.44164 -23.84061,-46.43954 -23.83961,-46.43901 -23.83983,-46.43879 -23.8414,-46.4379 -23.84258,-46.43959 -23.84411,-46.44111 -23.84731,-46.44368 -23.85025,-46.44698 -23.85084,-46.4485 -23.85164,-46.45135 -23.85144,-46.45191 -23.85178,-46.45237 -23.85279,-46.45455 -23.85391,-46.4561 -23.85719,-46.45719 -23.8581,-46.45707 -23.85882,-46.45761 -23.86015,-46.45858 -23.86045,-46.45895 -23.86246,-46.4597 -23.86318,-46.45973 -23.86463,-46.45846 -23.86529,-46.45862 -23.86614,-46.4599 -23.86609,-46.46422 -23.86249,-46.46546 -23.86091,-46.46583 -23.86101,-46.46731 -23.86412,-46.46816 -23.86487,-46.46788 -23.86533,-46.46668 -23.86514,-46.4664 -23.86558,-46.46788 -23.87098,-46.46878 -23.8714,-46.46971 -23.87326,-46.47098 -23.87334,-46.47176 -23.87424,-46.47283 -23.87458,-46.47342 -23.87597,-46.47434 -23.8766,-46.47485 -23.87851,-46.47661 -23.8793,-46.47807 -23.87919,-46.48165 -23.88472,-46.48287 -23.88584,-46.48444 -23.88567,-46.48458 -23.88507,-46.48354 -23.88408,-46.48525 -23.88345,-46.48769 -23.88456,-46.48717 -23.88266,-46.48797 -23.88089,-46.48772 -23.87782,-46.48897 -23.87676,-46.48946 -23.87524,-46.4915 -23.87431,-46.49006 -23.87325,-46.48956 -23.87166,-46.4929 -23.86955,-46.49605 -23.86489,-46.50271 -23.85871,-46.50388 -23.85603,-46.50437 -23.85122,-46.49679 -23.84508,-46.49438 -23.84228,-46.4887 -23.83874,-46.48838 -23.83914,-46.48902 -23.83952,-46.48831 -23.83987,-46.48828 -23.84033,-46.48758 -23.84035,-46.48741 -23.84165,-46.48805 -23.84176,-46.48869 -23.84121,-46.48913 -23.84208,-46.49022 -23.84192,-46.49006 -23.84258,-46.49076 -23.84245,-46.49097 -23.84285,-46.49146 -23.84237,-46.49207 -23.84269,-46.49298 -23.84157,-46.49323 -23.84187,-46.49278 -23.84226,-46.49276 -23.84291,-46.49365 -23.84293,-46.49429 -23.84239,-46.49445 -23.84261,-46.49319 -23.84353,-46.49341 -23.84417,-46.49418 -23.84464,-46.49433 -23.84534,-46.49405 -23.84473,-46.49317 -23.84458,-46.49282 -23.84383,-46.49193 -23.8434,-46.49099 -23.8437,-46.49067 -23.84427,-46.49048 -23.84363,-46.48989 -23.84331,-46.48926 -23.84368,-46.49001 -23.84475,-46.48926 -23.84555,-46.49003 -23.84577,-46.49058 -23.84503,-46.49087 -23.84526,-46.4897 -23.84659,-46.49042 -23.84677,-46.49021 -23.84735,-46.49127 -23.84714,-46.49037 -23.84867,-46.49095 -23.84927,-46.4912 -23.8488,-46.49166 -23.84886,-46.49192 -23.84969,-46.49248 -23.84976,-46.49238 -23.85026,-46.49353 -23.85027,-46.49353 -23.8509,-46.4944 -23.85086,-46.4965 -23.85173,-46.49362 -23.85154,-46.49357 -23.85208,-46.49434 -23.85255,-46.49438 -23.85301,-46.49592 -23.85295,-46.49493 -23.8535,-46.49632 -23.85473,-46.49579 -23.85481,-46.49636 -23.85491,-46.49575 -23.85506,-46.49485 -23.85445,-46.49389 -23.85474,-46.49441 -23.85565,-46.49393 -23.85557,-46.49382 -23.85619,-46.4946 -23.857,-46.49522 -23.85679,-46.49523 -23.85644,-46.49588 -23.8566,-46.49597 -23.8562,-46.49562 -23.85608,-46.49632 -23.85631,-46.49673 -23.85593,-46.4964 -23.85666,-46.49663 -23.85699,-46.49703 -23.85661,-46.49817 -23.85665,-46.49847 -23.85647,-46.49825 -23.85609,-46.49919 -23.85613,-46.49833 -23.85741,-46.4995 -23.85908,-46.49878 -23.85948,-46.49623 -23.85772,-46.49528 -23.85781,-46.495 -23.85802,-46.49536 -23.85843,-46.49437 -23.85983,-46.49451 -23.86013,-46.49395 -23.85901,-46.4934 -23.85907,-46.49459 -23.85831,-46.49453 -23.85775,-46.49378 -23.85733,-46.49351 -23.85671,-46.49295 -23.85732,-46.49264 -23.85655,-46.4933 -23.85566,-46.49241 -23.85543,-46.49261 -23.85482,-46.49227 -23.85444,-46.4915 -23.85561,-46.49176 -23.85616,-46.49158 -23.85833,-46.49051 -23.85833,-46.49002 -23.8589,-46.49019 -23.85936,-46.48982 -23.85919,-46.48969 -23.85991,-46.48896 -23.86058,-46.4893 -23.8589,-46.48745 -23.85899,-46.48804 -23.85848,-46.49005 -23.85824,-46.48996 -23.85754,-46.49064 -23.85777,-46.49069 -23.85666,-46.48992 -23.85562,-46.4891 -23.85544,-46.48949 -23.85539,-46.4892 -23.855,-46.49082 -23.85536,-46.49031 -23.85427,-46.49165 -23.8542,-46.49062 -23.85205,-46.48982 -23.85276,-46.48908 -23.85256,-46.48879 -23.85289,-46.48876 -23.85063,-46.48843 -23.84986,-46.48795 -23.84968,-46.48871 -23.84945,-46.48759 -23.84826,-46.48679 -23.84838,-46.48659 -23.8481,-46.48724 -23.84699,-46.48689 -23.84651,-46.48711 -23.84601,-46.48657 -23.84624,-46.48613 -23.84534,-46.48564 -23.84515,-46.48472 -23.84529,-46.48446 -23.84609,-46.48644 -23.84705,-46.48671 -23.84777,-46.48492 -23.84693,-46.48426 -23.84715,-46.48428 -23.84773,-46.48527 -23.84806,-46.4855 -23.84862,-46.48483 -23.84852,-46.48542 -23.84909,-46.48604 -23.84913,-46.48698 -23.85009,-46.48819 -23.8505,-46.48747 -23.85153,-46.48808 -23.85173,-46.48774 -23.85206,-46.48819 -23.85277,-46.48768 -23.85259,-46.48765 -23.85295,-46.48696 -23.85257,-46.48676 -23.85195,-46.48553 -23.85153,-46.48604 -23.85211,-46.48595 -23.85237,-46.48541 -23.85209,-46.48536 -23.85289,-46.48616 -23.85328,-46.48579 -23.85373,-46.48678 -23.85344,-46.48698 -23.85405,-46.48648 -23.85396,-46.48637 -23.85482,-46.48597 -23.85448,-46.48488 -23.85449,-46.4847 -23.85522,-46.48429 -23.85536,-46.48487 -23.85408,-46.48404 -23.85383,-46.4842 -23.85294,-46.48289 -23.85237,-46.48259 -23.85256,-46.48256 -23.85204,-46.48176 -23.85187,-46.48176 -23.85231,-46.48256 -23.85268,-46.48253 -23.85327,-46.48194 -23.85307,-46.48185 -23.85357,-46.48127 -23.85383,-46.48069 -23.85357,-46.48028 -23.85437,-46.48071 -23.85461,-46.48187 -23.85422,-46.4816 -23.85489,-46.48259 -23.85524,-46.48215 -23.85581,-46.48249 -23.85607,-46.48093 -23.85684,-46.48092 -23.8562,-46.48027 -23.85537,-46.48046 -23.85464,-46.47998 -23.85491,-46.47941 -23.85462,-46.47874 -23.8555,-46.4793 -23.85601,-46.47722 -23.85641,-46.47778 -23.85715,-46.47824 -23.85715,-46.47586 -23.85836,-46.47714 -23.85811,-46.47783 -23.85829,-46.4777 -23.85863,-46.47872 -23.85846,-46.47802 -23.85908,-46.47912 -23.85899,-46.48018 -23.85948,-46.48035 -23.85913,-46.48174 -23.8599,-46.48151 -23.86026,-46.48204 -23.86038,-46.48197 -23.86064,-46.48321 -23.86052,-46.4846 -23.86099,-46.48375 -23.86188,-46.4838 -23.86137,-46.4823 -23.86088,-46.482 -23.86231,-46.48173 -23.86113,-46.48124 -23.86085,-46.48117 -23.8618,-46.48071 -23.86237,-46.4813 -23.86328,-46.47982 -23.86222,-46.48042 -23.86157,-46.48063 -23.86061,-46.47929 -23.8603,-46.47879 -23.85947,-46.47801 -23.85971,-46.47888 -23.86098,-46.47794 -23.86108,-46.47722 -23.86024,-46.47656 -23.86065,-46.47639 -23.85948,-46.47586 -23.8593,-46.47603 -23.86,-46.47542 -23.86061,-46.47597 -23.86057,-46.47565 -23.86096,-46.47669 -23.86187,-46.47629 -23.86267,-46.4757 -23.86175,-46.47563 -23.86215,-46.47528 -23.86202,-46.47515 -23.86145,-46.47449 -23.86184,-46.47393 -23.86156,-46.47382 -23.86108,-46.47429 -23.86096,-46.47385 -23.86051,-46.4745 -23.86011,-46.47384 -23.85945,-46.47394 -23.85833,-46.47327 -23.85934,-46.47358 -23.85971,-46.4728 -23.85973,-46.47259 -23.85906,-46.47248 -23.86022,-46.47187 -23.8602,-46.47141 -23.86094,-46.47078 -23.86117,-46.47167 -23.86112,-46.47147 -23.86136,-46.47228 -23.86224,-46.47302 -23.86214,-46.4737 -23.86259,-46.47309 -23.863,-46.47336 -23.86351,-46.47498 -23.86453,-46.47423 -23.86528,-46.47268 -23.86542,-46.47325 -23.86678,-46.4731 -23.8674,-46.47381 -23.86762,-46.47423 -23.86833,-46.47355 -23.86884,-46.47236 -23.8677,-46.47079 -23.86718,-46.47131 -23.86669,-46.4708 -23.86629,-46.47087 -23.8634,-46.47012 -23.86309,-46.46987 -23.86437,-46.47069 -23.86571,-46.47073 -23.8663,-46.47037 -23.86651,-46.47071 -23.86719,-46.4693 -23.86726,-46.46897 -23.86846,-46.46847 -23.86864,-46.46873 -23.86751,-46.46805 -23.86593,-46.46843 -23.86489,-46.468 -23.86288,-46.46875 -23.86293,-46.46835 -23.86261,-46.46894 -23.86222,-46.46912 -23.86145,-46.46864 -23.8609,-46.46816 -23.86094,-46.46786 -23.85952,-46.46664 -23.85939,-46.46657 -23.85873,-46.46752 -23.85851,-46.46374 -23.85721,-46.46329 -23.85743,-46.46315 -23.85848,-46.4628 -23.85855,-46.46288 -23.8593,-46.46117 -23.8591,-46.46106 -23.85861,-46.45985 -23.85875,-46.4598 -23.8583,-46.46127 -23.85826,-46.46145 -23.85779,-46.46028 -23.85659,-46.45897 -23.85613,-46.46177 -23.85643,-46.46204 -23.85677,-46.46179 -23.85756,-46.46227 -23.85829,-46.46295 -23.85825,-46.46296 -23.85731,-46.46372 -23.85685,-46.46366 -23.8564,-46.46469 -23.85704,-46.46613 -23.85665,-46.46555 -23.85582,-46.46549 -23.85652,-46.46487 -23.85671,-46.4632 -23.85553,-46.46311 -23.85483,-46.46233 -23.85448,-46.46177 -23.85468,-46.46121 -23.85377,-46.46267 -23.85416,-46.46297 -23.85456,-46.4634 -23.85401,-46.46377 -23.85452,-46.46359 -23.85513,-46.46397 -23.85498,-46.46432 -23.85537,-46.46456 -23.85506,-46.46507 -23.85545,-46.46543 -23.85493,-46.46631 -23.85558,-46.46625 -23.85649,-46.46761 -23.85561,-46.46806 -23.856,-46.46814 -23.85687,-46.46857 -23.85593,-46.46919 -23.85666,-46.47095 -23.85615,-46.46945 -23.85586,-46.46924 -23.85486,-46.46866 -23.85483,-46.4683 -23.85419,-46.46823 -23.8539,-46.46892 -23.85376,-46.46836 -23.85297,-46.46709 -23.85354,-46.46702 -23.85256,-46.46778 -23.85232,-46.4677 -23.85191,-46.47147 -23.85361,-46.47236 -23.85438,-46.47261 -23.85513,-46.47328 -23.85436,-46.47382 -23.85434,-46.47373 -23.85385,-46.47291 -23.85356,-46.4731 -23.85276,-46.4726 -23.85333,-46.47225 -23.85261,-46.47037 -23.85241,-46.46951 -23.85189,-46.46943 -23.85096,-46.46863 -23.8508,-46.46853 -23.85039,-46.46916 -23.85056,-46.46921 -23.85017,-46.46966 -23.85068,-46.47105 -23.85046,-46.47218 -23.85081,-46.47083 -23.84902,-46.47134 -23.84881,-46.47296 -23.84938,-46.47314 -23.84891,-46.47366 -23.84916,-46.4729 -23.84836,-46.47154 -23.84815,-46.4721 -23.848,-46.47226 -23.84751,-46.47193 -23.84744,-46.47226 -23.84694,-46.47376 -23.8472,-46.47376 -23.84803,-46.47419 -23.84799,-46.47484 -23.84883,-46.47447 -23.84987,-46.47555 -23.85068,-46.47535 -23.85107,-46.47608 -23.85174,-46.47531 -23.85175,-46.47612 -23.85195,-46.47562 -23.85258,-46.47657 -23.8522,-46.47563 -23.85076,-46.47643 -23.85025,-46.47686 -23.85134,-46.47707 -23.85111,-46.47732 -23.85152,-46.47793 -23.85106,-46.47779 -23.85172,-46.47873 -23.85166,-46.47859 -23.85099,-46.4789 -23.8508,-46.47858 -23.85039,-46.47767 -23.85069,-46.47727 -23.85026,-46.47797 -23.85042,-46.47771 -23.84959,-46.47837 -23.84958,-46.47789 -23.84917,-46.47727 -23.84942,-46.477 -23.84894,-46.47638 -23.84907,-46.47675 -23.848,-46.47588 -23.84801,-46.47671 -23.84727,-46.47745 -23.84763,-46.47745 -23.84719,-46.47654 -23.84677,-46.47535 -23.84726,-46.47464 -23.84675,-46.47547 -23.8466,-46.47544 -23.84632,-46.47384 -23.84616,-46.47446 -23.84565,-46.47402 -23.84527,-46.47463 -23.84525,-46.47468 -23.8448,-46.47583 -23.84583,-46.47631 -23.8453,-46.47619 -23.84468,-46.47659 -23.84466,-46.47685 -23.84412,-46.47626 -23.84388,-46.4761 -23.84222,-46.47424 -23.84263,-46.4738 -23.84304,-46.47403 -23.84352,-46.47306 -23.84276,-46.47361 -23.84182,-46.47301 -23.84099,-46.47298 -23.8418,-46.47175 -23.84419,-46.47073 -23.84361,-46.4706 -23.84393,-46.4714 -23.845,-46.47131 -23.84607,-46.4708 -23.8466,-46.46889 -23.84748,-46.46881 -23.84788,-46.46832 -23.84758,-46.46847 -23.84711,-46.46919 -23.84696,-46.46885 -23.84641,-46.46958 -23.84623,-46.46987 -23.84541,-46.46884 -23.84288,-46.46934 -23.8427,-46.46944 -23.84214,-46.46881 -23.84181,-46.46858 -23.8428,-46.46808 -23.84275,-46.46647 -23.84401,-46.46646 -23.84466,-46.46581 -23.84426,-46.4662 -23.84531,-46.46545 -23.84528,-46.46382 -23.84647,-46.4632 -23.84646,-46.46304 -23.84678,-46.46359 -23.84698,-46.46277 -23.84717,-46.46254 -23.84843,-46.46184 -23.84848,-46.46136 -23.84678,-46.46233 -23.84667,-46.46248 -23.84609,-46.4633 -23.84571,-46.46419 -23.84426,-46.46296 -23.84329,-46.46275 -23.84246,-46.46524 -23.8434,-46.46456 -23.84225,-46.46549 -23.84227,-46.46541 -23.84141,-46.46636 -23.84104,-46.46541 -23.84087,-46.4666 -23.84027,-46.46597 -23.84027,-46.4655 -23.83964,-46.46649 -23.83948,-46.46605 -23.8389,-46.46643 -23.83872,-46.46628 -23.83843,-46.46573 -23.83812,-46.46526 -23.83806,-46.4651 -23.83866,-46.46416 -23.83848,-46.4638 -23.83883,-46.46356 -23.83827,-46.46466 -23.83802,-46.46445 -23.83757,-46.46296 -23.83861,-46.4628 -23.83804,-46.46199 -23.83832,-46.46241 -23.83783,-46.46371 -23.83755,-46.4638 -23.8372,-46.46227 -23.83731,-46.46309 -23.83658,-46.46194 -23.83577,-46.46157 -23.83505,-46.4618 -23.83469,-46.46259 -23.83516,-46.4629 -23.83419,-46.46375 -23.8343,-46.46356 -23.83571,-46.46477 -23.83715,-46.46429 -23.83522,-46.46498 -23.83547,-46.46541 -23.83513,-46.46545 -23.83556,-46.46617 -23.83518,-46.4656 -23.83605,-46.4662 -23.83597,-46.4668 -23.83501,-46.46656 -23.83573,-46.46698 -23.83631,-46.46609 -23.83636,-46.46596 -23.83717,-46.4677 -23.83798,-46.46783 -23.83864,-46.46843 -23.83911,-46.46848 -23.83798,-46.46715 -23.83636,-46.46715 -23.83555,-46.46741 -23.83595,-46.46783 -23.83522,-46.4678 -23.83629,-46.46801 -23.83587,-46.46834 -23.83605,-46.46819 -23.83636,-46.46953 -23.83655,-46.46892 -23.83696,-46.46902 -23.83728,-46.4701 -23.83812,-46.47057 -23.83809,-46.47109 -23.83702,-46.46994 -23.83603,-46.47039 -23.83582,-46.47044 -23.83524,-46.47182 -23.837,-46.47208 -23.83798,-46.47143 -23.83823,-46.47193 -23.83893,-46.47269 -23.83882,-46.47248 -23.83744,-46.47362 -23.83667,-46.47385 -23.83738,-46.47515 -23.83786,-46.47478 -23.8391,-46.47543 -23.83998,-46.47596 -23.83997,-46.47604 -23.83882,-46.47727 -23.83967,-46.47722 -23.8391,-46.47633 -23.83812,-46.47657 -23.83748,-46.47688 -23.83848,-46.47763 -23.83888,-46.47749 -23.83849,-46.47793 -23.83802,-46.47797 -23.83875,-46.47861 -23.83889,-46.47804 -23.83936,-46.47879 -23.83956,-46.47833 -23.84,-46.47882 -23.84117,-46.47912 -23.84042,-46.47971 -23.84027,-46.48019 -23.83949,-46.47958 -23.83847,-46.48031 -23.83919,-46.48103 -23.83817,-46.48089 -23.8386,-46.48118 -23.83864,-46.48032 -23.83937,-46.47955 -23.84099,-46.4796 -23.84173,-46.48109 -23.84025,-46.48031 -23.84165,-46.48046 -23.84203,-46.48166 -23.84314,-46.48138 -23.84209,-46.48189 -23.84145,-46.48224 -23.84286,-46.4828 -23.84142,-46.48287 -23.84314,-46.48341 -23.84351,-46.48412 -23.84285,-46.48399 -23.8419,-46.48433 -23.84156,-46.48456 -23.8429,-46.48511 -23.84293,-46.48488 -23.84227,-46.48521 -23.84134,-46.48458 -23.84129,-46.48477 -23.84075,-46.48415 -23.8406,-46.48488 -23.84011,-46.48544 -23.84056,-46.48548 -23.84011,-46.4849 -23.84004,-46.48467 -23.83955,-46.48364 -23.8396,-46.48336 -23.83875,-46.48244 -23.83926,-46.48247 -23.83834,-46.48196 -23.83786,-46.48366 -23.8382,-46.48373 -23.83786,-46.48275 -23.83705,-46.4819 -23.83706,-46.48113 -23.8365,-46.48208 -23.83524,-46.48231 -23.83622,-46.48297 -23.83612,-46.48467 -23.83818,-46.48624 -23.83855,-46.48528 -23.83752,-46.48573 -23.83729,-46.48595 -23.83648,-46.4837 -23.83462,-46.44857 -23.80909,-46.4304 -23.80332,-46.43198 -23.80566,-46.4327 -23.80777,-46.43152 -23.81031,-46.42987 -23.81153,-46.42781 -23.81186,-46.42627 -23.8129,-46.42417 -23.8125,-46.42285 -23.81313,-46.42101 -23.81255,-46.41978 -23.81376,-46.41777 -23.81312,-46.41691 -23.81491,-46.41458 -23.81582,-46.41245 -23.81571,-46.41121 -23.8148,-46.4103 -23.81538,-46.41164 -23.81666,-46.41343 -23.81755,-46.41481 -23.818,-46.41514 -23.81702,-46.41919 -23.81917,-46.42081 -23.82031,-46.42422 -23.82393,-46.42659 -23.82527,-46.43172 -23.826,-46.43378 -23.82548,-46.43366 -23.82424,-46.4343 -23.82409,-46.43687 -23.82537,-46.43781 -23.82631,-46.43827 -23.82773,-46.43729 -23.82851,-46.4373 -23.82924,-46.43839 -23.82962,-46.43903 -23.82842,-46.43943 -23.82837,-46.44008 -23.82959,-46.44114 -23.82871,-46.44451 -23.82913,-46.44417 -23.83012)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'alto-da-serra'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Alves Dias', 'alves-dias', 'sp-sao-bernardo-do-campo-alves-dias', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58729 -23.72209,-46.5878 -23.7207,-46.58969 -23.71854,-46.59508 -23.71612,-46.59531 -23.71477,-46.59454 -23.71478,-46.59432 -23.71207,-46.59265 -23.7118,-46.59329 -23.70883,-46.59065 -23.70674,-46.59031 -23.70598,-46.59088 -23.70508,-46.59064 -23.70461,-46.58962 -23.70562,-46.58844 -23.70837,-46.58605 -23.7119,-46.58539 -23.71399,-46.58208 -23.71661,-46.58008 -23.72115,-46.57835 -23.72726,-46.57752 -23.72837,-46.57857 -23.73149,-46.58157 -23.73318,-46.58209 -23.73434,-46.58155 -23.73545,-46.58408 -23.73521,-46.58498 -23.73479,-46.58441 -23.73413,-46.58456 -23.73225,-46.58385 -23.73163,-46.58376 -23.73105,-46.58552 -23.72844,-46.58546 -23.72764,-46.58588 -23.72753,-46.58566 -23.72686,-46.58616 -23.72635,-46.58587 -23.72551,-46.58496 -23.7256,-46.58514 -23.7251,-46.58473 -23.72453,-46.58537 -23.72339,-46.58632 -23.72342,-46.5874 -23.72406,-46.58729 -23.72209)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'alves-dias'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Anchieta', 'anchieta', 'sp-sao-bernardo-do-campo-anchieta', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5621 -23.68519,-46.56642 -23.68483,-46.56961 -23.67556,-46.56833 -23.67217,-46.56774 -23.67144,-46.55316 -23.66909,-46.55401 -23.67182,-46.55333 -23.67417,-46.55326 -23.67713,-46.55356 -23.67828,-46.55465 -23.67954,-46.55387 -23.6829,-46.55792 -23.68305,-46.55912 -23.68544,-46.5621 -23.68519)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'anchieta'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Assunção', 'assuncao', 'sp-sao-bernardo-do-campo-assuncao', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55865 -23.71794,-46.55308 -23.7232,-46.55703 -23.72593,-46.57013 -23.72667,-46.57021 -23.7289,-46.57533 -23.72803,-46.57752 -23.72837,-46.57835 -23.72726,-46.57943 -23.72334,-46.58178 -23.71704,-46.58292 -23.7157,-46.58539 -23.71399,-46.58611 -23.71169,-46.56142 -23.71133,-46.56104 -23.71516,-46.55865 -23.71794)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'assuncao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Baeta Neves', 'baeta-neves', 'sp-sao-bernardo-do-campo-baeta-neves', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53483 -23.7061,-46.5407 -23.70315,-46.54773 -23.70007,-46.54864 -23.70004,-46.54865 -23.69943,-46.54558 -23.69966,-46.54521 -23.69818,-46.5445 -23.69839,-46.54348 -23.69772,-46.54303 -23.69693,-46.54945 -23.69389,-46.54844 -23.69213,-46.54745 -23.68553,-46.54692 -23.68426,-46.54459 -23.68386,-46.54143 -23.68573,-46.5395 -23.68749,-46.53919 -23.68893,-46.53765 -23.69047,-46.53689 -23.69413,-46.53686 -23.69632,-46.53431 -23.69765,-46.53408 -23.69923,-46.53295 -23.70054,-46.53014 -23.70164,-46.52914 -23.70343,-46.52819 -23.70314,-46.5263 -23.70206,-46.52375 -23.70135,-46.52243 -23.70271,-46.52011 -23.70058,-46.51931 -23.70366,-46.51883 -23.7036,-46.51833 -23.70424,-46.51775 -23.70413,-46.51659 -23.70574,-46.51687 -23.7066,-46.51767 -23.70708,-46.51758 -23.70892,-46.52044 -23.71015,-46.5203 -23.71133,-46.52097 -23.71172,-46.52074 -23.71084,-46.52142 -23.71055,-46.52299 -23.71019,-46.5233 -23.711,-46.52444 -23.71052,-46.52556 -23.70809,-46.5261 -23.70781,-46.53015 -23.70751,-46.53275 -23.70634,-46.53324 -23.70696,-46.53483 -23.7061)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'baeta-neves'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Balneária', 'balnearia', 'sp-sao-bernardo-do-campo-balnearia', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53696 -23.76601,-46.53573 -23.76606,-46.53419 -23.7653,-46.53435 -23.76848,-46.53277 -23.77142,-46.53413 -23.7716,-46.53628 -23.77107,-46.53741 -23.77179,-46.53755 -23.77112,-46.53797 -23.77101,-46.53907 -23.77145,-46.54009 -23.77356,-46.54093 -23.77362,-46.54096 -23.77586,-46.54225 -23.77623,-46.54447 -23.77513,-46.54449 -23.77425,-46.54538 -23.77394,-46.54627 -23.77303,-46.54876 -23.7781,-46.54887 -23.77956,-46.55105 -23.78053,-46.55442 -23.78012,-46.55514 -23.78093,-46.55597 -23.77911,-46.557 -23.77825,-46.5569 -23.7771,-46.55612 -23.77692,-46.55528 -23.77731,-46.55608 -23.77616,-46.556 -23.77565,-46.55494 -23.77503,-46.55328 -23.77542,-46.55346 -23.77421,-46.55239 -23.77416,-46.55163 -23.77462,-46.55243 -23.77322,-46.55179 -23.77228,-46.5513 -23.77184,-46.55055 -23.77184,-46.55019 -23.77126,-46.54847 -23.7705,-46.54742 -23.76959,-46.54598 -23.76936,-46.54579 -23.76743,-46.54448 -23.76579,-46.54047 -23.76486,-46.54017 -23.76524,-46.53849 -23.76534,-46.53803 -23.76596,-46.53696 -23.76601)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'balnearia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Batistini', 'batistini', 'sp-sao-bernardo-do-campo-batistini', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57978 -23.778,-46.5796 -23.77988,-46.58021 -23.77996,-46.58118 -23.77885,-46.58129 -23.77743,-46.58219 -23.7774,-46.58234 -23.77833,-46.58271 -23.7784,-46.58307 -23.77776,-46.58406 -23.77982,-46.5855 -23.78099,-46.58599 -23.78077,-46.58561 -23.78016,-46.58647 -23.78009,-46.58621 -23.7793,-46.58654 -23.77859,-46.58592 -23.77726,-46.58636 -23.77717,-46.58643 -23.77671,-46.58573 -23.77481,-46.58429 -23.77429,-46.58545 -23.77358,-46.58564 -23.77291,-46.58624 -23.77298,-46.58597 -23.77379,-46.58655 -23.77474,-46.58723 -23.77472,-46.58686 -23.77525,-46.58707 -23.77591,-46.58741 -23.77641,-46.58816 -23.77659,-46.58782 -23.77754,-46.58864 -23.77781,-46.58798 -23.77846,-46.58834 -23.78008,-46.58886 -23.78065,-46.58954 -23.78092,-46.59106 -23.77999,-46.59225 -23.77807,-46.59208 -23.77723,-46.59291 -23.77728,-46.59345 -23.77786,-46.59302 -23.77888,-46.59308 -23.78044,-46.59214 -23.7805,-46.59213 -23.78147,-46.59173 -23.78182,-46.59142 -23.78124,-46.59102 -23.78121,-46.59095 -23.78179,-46.59016 -23.78257,-46.59028 -23.7835,-46.58967 -23.78349,-46.58959 -23.78408,-46.59131 -23.78459,-46.5931 -23.78674,-46.59767 -23.78759,-46.59905 -23.78849,-46.59989 -23.78778,-46.60045 -23.78847,-46.60113 -23.78831,-46.60146 -23.78919,-46.60192 -23.78919,-46.60103 -23.7896,-46.60093 -23.79027,-46.60184 -23.79059,-46.60233 -23.79051,-46.60289 -23.78912,-46.60273 -23.78813,-46.60359 -23.78892,-46.60497 -23.78912,-46.60477 -23.78764,-46.60618 -23.78875,-46.60704 -23.7908,-46.6077 -23.79096,-46.60906 -23.78962,-46.60821 -23.78852,-46.60895 -23.78838,-46.60929 -23.78788,-46.60938 -23.78838,-46.61076 -23.78793,-46.61115 -23.78625,-46.61097 -23.7854,-46.61002 -23.78416,-46.60902 -23.78355,-46.60837 -23.78376,-46.6082 -23.78424,-46.60834 -23.78584,-46.60773 -23.78544,-46.60691 -23.78566,-46.60737 -23.78453,-46.60729 -23.78319,-46.60531 -23.78164,-46.60463 -23.78152,-46.60267 -23.78214,-46.60214 -23.78193,-46.60203 -23.78138,-46.60315 -23.78091,-46.60318 -23.78059,-46.60138 -23.77909,-46.6024 -23.77921,-46.60268 -23.77892,-46.60242 -23.77751,-46.60293 -23.77751,-46.60373 -23.77966,-46.60548 -23.77962,-46.60503 -23.77656,-46.60569 -23.77747,-46.60581 -23.77853,-46.60674 -23.77965,-46.60839 -23.77734,-46.60879 -23.77741,-46.60767 -23.77986,-46.6079 -23.78053,-46.6086 -23.78084,-46.6094 -23.77986,-46.60967 -23.78071,-46.61056 -23.77878,-46.61025 -23.77818,-46.61123 -23.77728,-46.61155 -23.77628,-46.61155 -23.77888,-46.61326 -23.77871,-46.61415 -23.77947,-46.61565 -23.77927,-46.61657 -23.77893,-46.61643 -23.77779,-46.61679 -23.77657,-46.61839 -23.77685,-46.61939 -23.77644,-46.62002 -23.77567,-46.61975 -23.77496,-46.61842 -23.77405,-46.61884 -23.77358,-46.62358 -23.77182,-46.62287 -23.76883,-46.62208 -23.76812,-46.61943 -23.76747,-46.61836 -23.76577,-46.61658 -23.76547,-46.61589 -23.76553,-46.61573 -23.76587,-46.61605 -23.76711,-46.61567 -23.76877,-46.6151 -23.76907,-46.6153 -23.76715,-46.6148 -23.76618,-46.61245 -23.7662,-46.61101 -23.76658,-46.61107 -23.76779,-46.60999 -23.76771,-46.60934 -23.76829,-46.60903 -23.76885,-46.60905 -23.77211,-46.60813 -23.76945,-46.60715 -23.76925,-46.60506 -23.7698,-46.60469 -23.76956,-46.60801 -23.76809,-46.60822 -23.76713,-46.60733 -23.7666,-46.60298 -23.76578,-46.60195 -23.76622,-46.60014 -23.76559,-46.59895 -23.76638,-46.59844 -23.76576,-46.59736 -23.76534,-46.59695 -23.7658,-46.59193 -23.76333,-46.58687 -23.76363,-46.58548 -23.752,-46.58429 -23.75009,-46.58225 -23.74886,-46.57736 -23.74844,-46.57545 -23.74774,-46.57512 -23.74809,-46.57547 -23.74876,-46.57309 -23.75057,-46.57283 -23.75033,-46.57208 -23.7509,-46.56475 -23.75068,-46.56312 -23.75113,-46.56021 -23.75272,-46.56083 -23.755,-46.5615 -23.75589,-46.56153 -23.75704,-46.56297 -23.75899,-46.56226 -23.7608,-46.56304 -23.76535,-46.56364 -23.76535,-46.56339 -23.76585,-46.56408 -23.76648,-46.56794 -23.76517,-46.56792 -23.76565,-46.56888 -23.76613,-46.56493 -23.76717,-46.56433 -23.76784,-46.56446 -23.7698,-46.56503 -23.77089,-46.56634 -23.77007,-46.5659 -23.77116,-46.56631 -23.77162,-46.56562 -23.77237,-46.56589 -23.77286,-46.56699 -23.77364,-46.56803 -23.77336,-46.56957 -23.77131,-46.57043 -23.77152,-46.57108 -23.77095,-46.5726 -23.77106,-46.57299 -23.77042,-46.5746 -23.77006,-46.57385 -23.77128,-46.57274 -23.77147,-46.57177 -23.77219,-46.57189 -23.77265,-46.57096 -23.77248,-46.57023 -23.77349,-46.56933 -23.77353,-46.56931 -23.77437,-46.56857 -23.77463,-46.56838 -23.77553,-46.56869 -23.77611,-46.5703 -23.77612,-46.57133 -23.77749,-46.57319 -23.77539,-46.57374 -23.77797,-46.57498 -23.77776,-46.57494 -23.77817,-46.57621 -23.77885,-46.57662 -23.77849,-46.57656 -23.77694,-46.57701 -23.77659,-46.57795 -23.77375,-46.57816 -23.77559,-46.57762 -23.77815,-46.57868 -23.77873,-46.57978 -23.778)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'batistini'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Botujuru', 'botujuru', 'sp-sao-bernardo-do-campo-botujuru', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55795 -23.74961,-46.5556 -23.7471,-46.55376 -23.74703,-46.55397 -23.746,-46.55372 -23.74589,-46.54427 -23.7457,-46.54122 -23.7444,-46.54024 -23.74447,-46.53922 -23.74707,-46.53404 -23.75445,-46.53395 -23.75588,-46.53459 -23.75807,-46.53384 -23.76189,-46.53419 -23.7653,-46.53493 -23.7657,-46.53595 -23.76611,-46.53789 -23.76599,-46.53866 -23.76527,-46.54042 -23.76502,-46.54448 -23.76579,-46.54579 -23.76743,-46.54714 -23.76749,-46.54868 -23.76922,-46.55114 -23.77023,-46.55187 -23.76953,-46.55231 -23.76677,-46.55305 -23.76546,-46.55358 -23.76739,-46.55298 -23.76814,-46.55335 -23.76982,-46.55285 -23.77097,-46.55382 -23.77258,-46.55774 -23.77468,-46.55834 -23.77443,-46.55946 -23.77192,-46.55925 -23.77414,-46.56012 -23.77564,-46.56251 -23.77537,-46.56367 -23.77484,-46.56369 -23.77419,-46.56312 -23.77394,-46.56384 -23.77354,-46.56405 -23.77288,-46.56301 -23.77278,-46.56358 -23.77182,-46.56288 -23.77094,-46.56268 -23.76991,-46.56173 -23.76925,-46.56231 -23.76844,-46.56179 -23.76698,-46.56209 -23.76657,-46.56189 -23.76585,-46.56103 -23.76437,-46.55929 -23.76384,-46.55943 -23.76285,-46.56044 -23.7635,-46.56125 -23.76274,-46.56141 -23.76129,-46.56048 -23.76036,-46.56177 -23.76054,-46.56257 -23.75878,-46.56245 -23.75826,-46.56153 -23.75704,-46.56147 -23.75578,-46.56083 -23.755,-46.55967 -23.7512,-46.55795 -23.74961)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'botujuru'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Capivari', 'capivari', 'sp-sao-bernardo-do-campo-capivari', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.546 -23.81297,-46.54789 -23.80949,-46.54784 -23.80889,-46.54596 -23.80867,-46.54473 -23.80984,-46.54383 -23.80913,-46.54238 -23.81037,-46.54055 -23.81128,-46.54072 -23.81172,-46.54294 -23.81206,-46.54154 -23.81275,-46.54202 -23.81349,-46.54098 -23.81385,-46.5418 -23.81487,-46.54093 -23.81552,-46.54111 -23.8168,-46.54067 -23.81731,-46.54109 -23.81747,-46.54288 -23.81678,-46.54282 -23.81737,-46.54182 -23.8183,-46.54235 -23.8187,-46.54313 -23.81849,-46.54286 -23.81913,-46.5414 -23.81965,-46.54135 -23.82016,-46.54211 -23.82085,-46.54088 -23.82128,-46.54036 -23.82268,-46.54124 -23.82248,-46.54243 -23.82104,-46.54419 -23.82017,-46.54306 -23.82252,-46.54236 -23.82284,-46.54146 -23.82412,-46.5418 -23.82432,-46.54277 -23.82384,-46.5426 -23.82426,-46.54322 -23.82444,-46.54523 -23.82376,-46.54397 -23.82524,-46.54242 -23.82556,-46.54276 -23.82619,-46.54352 -23.82583,-46.54377 -23.82673,-46.54778 -23.82581,-46.54771 -23.82634,-46.54611 -23.82697,-46.54533 -23.82771,-46.54642 -23.8291,-46.54847 -23.82809,-46.54807 -23.82905,-46.54851 -23.8299,-46.54725 -23.82999,-46.54724 -23.83076,-46.54791 -23.83181,-46.54857 -23.83195,-46.5487 -23.83326,-46.55047 -23.83521,-46.54934 -23.83697,-46.54876 -23.83691,-46.54912 -23.8359,-46.54801 -23.83487,-46.54794 -23.83423,-46.5462 -23.83196,-46.54562 -23.8318,-46.54526 -23.83069,-46.54262 -23.82831,-46.54035 -23.82729,-46.53934 -23.82773,-46.53748 -23.82784,-46.53691 -23.82873,-46.53763 -23.82915,-46.53902 -23.82831,-46.539 -23.83076,-46.54054 -23.8326,-46.54103 -23.83383,-46.54245 -23.83323,-46.54234 -23.83389,-46.54387 -23.83447,-46.54431 -23.83564,-46.54415 -23.83699,-46.54329 -23.83846,-46.54522 -23.84024,-46.54338 -23.84039,-46.54555 -23.84125,-46.54677 -23.84061,-46.54803 -23.83918,-46.5475 -23.8405,-46.54784 -23.84184,-46.54712 -23.84169,-46.54626 -23.84243,-46.5466 -23.84351,-46.54866 -23.8437,-46.54973 -23.84295,-46.55002 -23.84332,-46.54968 -23.84404,-46.55014 -23.84436,-46.55295 -23.84287,-46.55283 -23.84353,-46.55156 -23.84498,-46.55418 -23.8468,-46.55391 -23.84712,-46.55292 -23.84699,-46.55096 -23.84587,-46.54922 -23.84581,-46.54902 -23.84729,-46.54976 -23.84754,-46.55103 -23.84723,-46.5507 -23.84878,-46.55092 -23.84936,-46.55142 -23.84977,-46.55205 -23.84966,-46.55285 -23.85063,-46.55326 -23.8507,-46.55385 -23.84987,-46.55399 -23.8506,-46.55438 -23.85073,-46.55496 -23.84996,-46.55636 -23.84955,-46.55697 -23.84891,-46.55786 -23.84941,-46.55867 -23.848,-46.55931 -23.84974,-46.56187 -23.84997,-46.56371 -23.85112,-46.56127 -23.85126,-46.56067 -23.85188,-46.55974 -23.85096,-46.55825 -23.85099,-46.5576 -23.85127,-46.55754 -23.85173,-46.5561 -23.85215,-46.55587 -23.85341,-46.55551 -23.85334,-46.55541 -23.85237,-46.55406 -23.8522,-46.55328 -23.85269,-46.5538 -23.85417,-46.55527 -23.85565,-46.55572 -23.85551,-46.5559 -23.85471,-46.55676 -23.85629,-46.55771 -23.85668,-46.55904 -23.85453,-46.55885 -23.85632,-46.55911 -23.8568,-46.56092 -23.85668,-46.5623 -23.85579,-46.56143 -23.85704,-46.56187 -23.85776,-46.56288 -23.8582,-46.56386 -23.85726,-46.56371 -23.85849,-46.56519 -23.85954,-46.56654 -23.85791,-46.56606 -23.85962,-46.56683 -23.86048,-46.56791 -23.8606,-46.56624 -23.86103,-46.56469 -23.86012,-46.56378 -23.86049,-46.5633 -23.86001,-46.56174 -23.86024,-46.5597 -23.85869,-46.55866 -23.85871,-46.55812 -23.85955,-46.55777 -23.85877,-46.55708 -23.85837,-46.55646 -23.85865,-46.5558 -23.86085,-46.55683 -23.86175,-46.55674 -23.86212,-46.55725 -23.86225,-46.55798 -23.8608,-46.55855 -23.86063,-46.55789 -23.86285,-46.55932 -23.86359,-46.56051 -23.86347,-46.56083 -23.86249,-46.56095 -23.86383,-46.55979 -23.86468,-46.56008 -23.86508,-46.56151 -23.86482,-46.56198 -23.86552,-46.56238 -23.864,-46.56354 -23.86443,-46.56423 -23.86417,-46.56406 -23.86623,-46.56451 -23.86668,-46.56524 -23.8666,-46.56699 -23.86392,-46.56672 -23.86656,-46.56684 -23.86721,-46.56737 -23.86702,-46.56773 -23.86733,-46.56776 -23.86859,-46.56611 -23.86997,-46.56568 -23.86969,-46.56415 -23.87138,-46.56319 -23.86986,-46.56185 -23.86981,-46.5616 -23.87028,-46.56151 -23.87075,-46.56236 -23.87107,-46.56244 -23.87211,-46.56159 -23.87264,-46.56215 -23.87363,-46.56118 -23.87373,-46.56127 -23.87421,-46.56188 -23.87481,-46.56352 -23.87493,-46.56469 -23.87595,-46.56331 -23.87632,-46.5619 -23.87587,-46.56222 -23.87691,-46.5637 -23.87804,-46.55719 -23.87834,-46.55684 -23.87805,-46.55724 -23.87636,-46.55619 -23.87557,-46.55603 -23.87481,-46.55674 -23.87257,-46.55821 -23.8722,-46.55765 -23.87141,-46.55622 -23.8714,-46.556 -23.87107,-46.55785 -23.86994,-46.55841 -23.8685,-46.5575 -23.86714,-46.55649 -23.86719,-46.55593 -23.86664,-46.55496 -23.86781,-46.55499 -23.86867,-46.55534 -23.86915,-46.55494 -23.86928,-46.55499 -23.86972,-46.55581 -23.87007,-46.55588 -23.87044,-46.55538 -23.87036,-46.55474 -23.8714,-46.55396 -23.87181,-46.55394 -23.87254,-46.55317 -23.87185,-46.55379 -23.87032,-46.55393 -23.86801,-46.55362 -23.86781,-46.55283 -23.86854,-46.55244 -23.86979,-46.5528 -23.87031,-46.55239 -23.87312,-46.55302 -23.87337,-46.55281 -23.87449,-46.55417 -23.87764,-46.55307 -23.8771,-46.5517 -23.87567,-46.55176 -23.87499,-46.55079 -23.87531,-46.55048 -23.87496,-46.55136 -23.8743,-46.55163 -23.87221,-46.55098 -23.86961,-46.55031 -23.86934,-46.54954 -23.87049,-46.55007 -23.87124,-46.54894 -23.87108,-46.5486 -23.87144,-46.5493 -23.87195,-46.54889 -23.87246,-46.55012 -23.87315,-46.5492 -23.87371,-46.54814 -23.87332,-46.54753 -23.87385,-46.5485 -23.87447,-46.54744 -23.87464,-46.54918 -23.87577,-46.54886 -23.87677,-46.54782 -23.87744,-46.54695 -23.87733,-46.54606 -23.87815,-46.54659 -23.87886,-46.54601 -23.87978,-46.54678 -23.87988,-46.54739 -23.88063,-46.54727 -23.8811,-46.55262 -23.88561,-46.55385 -23.8856,-46.55593 -23.87964,-46.55662 -23.87884,-46.56283 -23.87862,-46.56721 -23.88387,-46.56599 -23.8874,-46.56823 -23.88652,-46.56959 -23.88758,-46.57047 -23.88778,-46.57298 -23.89361,-46.57513 -23.89592,-46.57659 -23.89617,-46.57779 -23.89539,-46.58132 -23.89439,-46.58322 -23.89448,-46.58498 -23.89362,-46.5855 -23.89388,-46.58707 -23.89349,-46.58967 -23.89425,-46.59076 -23.89378,-46.59203 -23.89427,-46.59239 -23.89348,-46.59316 -23.8931,-46.59441 -23.89364,-46.59466 -23.89499,-46.59567 -23.895,-46.59624 -23.89541,-46.59689 -23.89392,-46.60074 -23.89348,-46.60165 -23.89263,-46.60177 -23.89163,-46.60122 -23.89123,-46.60195 -23.89013,-46.60086 -23.88946,-46.60101 -23.88824,-46.60034 -23.88723,-46.59982 -23.88429,-46.59459 -23.8809,-46.59407 -23.88101,-46.58605 -23.87621,-46.58428 -23.87551,-46.58355 -23.87181,-46.5844 -23.86849,-46.58201 -23.86707,-46.58226 -23.86497,-46.58391 -23.8638,-46.58344 -23.8628,-46.58412 -23.86086,-46.58397 -23.86015,-46.58532 -23.85891,-46.58593 -23.85745,-46.58533 -23.85619,-46.58542 -23.8554,-46.58629 -23.85394,-46.58708 -23.85396,-46.58805 -23.85231,-46.58874 -23.85018,-46.58799 -23.84917,-46.588 -23.84864,-46.58838 -23.84805,-46.58901 -23.84799,-46.58995 -23.84552,-46.5891 -23.84262,-46.58874 -23.83906,-46.58751 -23.83906,-46.58716 -23.83833,-46.58575 -23.83746,-46.58468 -23.83829,-46.58367 -23.83792,-46.58039 -23.83919,-46.57946 -23.83856,-46.57703 -23.83787,-46.57556 -23.83679,-46.57423 -23.83704,-46.57052 -23.83525,-46.56775 -23.83622,-46.56591 -23.83631,-46.56477 -23.83524,-46.56338 -23.83276,-46.56014 -23.83061,-46.55912 -23.82939,-46.55828 -23.82614,-46.55855 -23.82311,-46.55784 -23.82292,-46.55635 -23.82486,-46.55566 -23.82469,-46.55565 -23.82394,-46.55681 -23.82249,-46.55674 -23.82169,-46.5562 -23.82166,-46.55511 -23.82284,-46.55332 -23.8232,-46.55476 -23.82167,-46.55484 -23.82082,-46.55578 -23.8205,-46.55608 -23.81958,-46.55601 -23.81826,-46.55441 -23.81773,-46.5538 -23.81788,-46.55286 -23.81931,-46.55205 -23.81985,-46.55236 -23.81842,-46.55309 -23.81739,-46.55502 -23.81667,-46.55476 -23.81599,-46.55505 -23.81458,-46.55405 -23.81385,-46.55306 -23.81419,-46.55097 -23.81672,-46.54857 -23.81885,-46.54988 -23.81525,-46.55053 -23.81515,-46.55085 -23.8148,-46.55075 -23.81411,-46.55172 -23.8137,-46.55256 -23.81266,-46.5521 -23.81195,-46.55269 -23.81154,-46.55269 -23.81106,-46.55204 -23.81012,-46.54919 -23.8095,-46.546 -23.81297)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'capivari'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Centro', 'centro', 'sp-sao-bernardo-do-campo-centro', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54888 -23.70651,-46.54633 -23.70834,-46.54234 -23.71374,-46.54187 -23.71516,-46.54207 -23.71648,-46.54129 -23.718,-46.54103 -23.72019,-46.5391 -23.721,-46.53881 -23.72182,-46.54501 -23.72248,-46.54884 -23.72155,-46.54939 -23.72202,-46.54941 -23.7228,-46.55193 -23.72442,-46.55924 -23.71739,-46.56104 -23.71516,-46.5614 -23.7137,-46.5614 -23.7049,-46.56088 -23.70485,-46.56125 -23.70354,-46.5613 -23.70039,-46.56642 -23.68483,-46.55912 -23.68544,-46.55792 -23.68305,-46.55677 -23.68311,-46.55387 -23.6829,-46.55294 -23.68383,-46.54984 -23.68474,-46.54692 -23.68426,-46.54745 -23.68553,-46.54844 -23.69213,-46.54945 -23.69389,-46.54303 -23.69693,-46.54348 -23.69772,-46.5445 -23.69839,-46.54521 -23.69818,-46.54558 -23.69966,-46.54865 -23.69943,-46.54864 -23.70004,-46.54954 -23.70005,-46.55139 -23.69944,-46.55072 -23.70558,-46.54888 -23.70651)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Cooperativa', 'cooperativa', 'sp-sao-bernardo-do-campo-cooperativa', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59251 -23.73157,-46.59159 -23.73555,-46.59097 -23.73673,-46.59191 -23.73889,-46.59251 -23.7394,-46.59408 -23.73918,-46.59683 -23.73955,-46.59798 -23.73923,-46.59858 -23.74084,-46.59931 -23.74119,-46.60685 -23.72866,-46.60703 -23.72796,-46.60613 -23.72697,-46.60622 -23.72394,-46.60505 -23.72023,-46.60488 -23.71846,-46.60422 -23.71785,-46.60382 -23.71803,-46.60197 -23.71739,-46.60064 -23.71642,-46.59965 -23.71333,-46.59848 -23.7125,-46.59699 -23.71084,-46.59329 -23.70883,-46.59265 -23.7118,-46.59432 -23.71207,-46.59454 -23.71478,-46.59531 -23.71477,-46.59508 -23.71612,-46.58969 -23.71854,-46.58764 -23.72103,-46.58729 -23.72209,-46.5874 -23.72406,-46.58632 -23.72342,-46.58537 -23.72339,-46.58473 -23.72453,-46.58514 -23.7251,-46.58496 -23.7256,-46.58587 -23.72551,-46.58616 -23.72635,-46.58566 -23.72686,-46.58588 -23.72753,-46.58546 -23.72764,-46.58552 -23.72844,-46.58376 -23.73105,-46.58385 -23.73163,-46.58456 -23.73225,-46.58441 -23.73413,-46.58498 -23.73479,-46.58924 -23.73579,-46.59155 -23.73166,-46.59212 -23.73131,-46.59251 -23.73157)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'cooperativa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Curucuto', 'curucuto', 'sp-sao-bernardo-do-campo-curucuto', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60876 -23.90474,-46.61331 -23.90545,-46.61324 -23.90487,-46.61386 -23.90422,-46.6137 -23.90324,-46.6142 -23.90111,-46.61544 -23.89945,-46.61573 -23.89718,-46.61536 -23.89581,-46.61771 -23.88881,-46.61803 -23.88523,-46.61676 -23.88077,-46.61671 -23.87958,-46.61712 -23.87866,-46.61563 -23.87651,-46.61592 -23.87505,-46.61466 -23.8745,-46.61566 -23.874,-46.61556 -23.87221,-46.61459 -23.87111,-46.61518 -23.87099,-46.61557 -23.86848,-46.61519 -23.86801,-46.61565 -23.86721,-46.61519 -23.86475,-46.61405 -23.86434,-46.61114 -23.86504,-46.60867 -23.86611,-46.60679 -23.8678,-46.60632 -23.86738,-46.60629 -23.86651,-46.60773 -23.86458,-46.61153 -23.86315,-46.61285 -23.86224,-46.61286 -23.86144,-46.61182 -23.86029,-46.61189 -23.85985,-46.61451 -23.86031,-46.61635 -23.85986,-46.61711 -23.85864,-46.61635 -23.85771,-46.61726 -23.85773,-46.61764 -23.85698,-46.61801 -23.85861,-46.61881 -23.85902,-46.61971 -23.85891,-46.62113 -23.85719,-46.62194 -23.85712,-46.62194 -23.85653,-46.62269 -23.85627,-46.62232 -23.85553,-46.62067 -23.85546,-46.62345 -23.85468,-46.62419 -23.8548,-46.6256 -23.85393,-46.62558 -23.85356,-46.6232 -23.85195,-46.62084 -23.8514,-46.62079 -23.8509,-46.61882 -23.85005,-46.61795 -23.84904,-46.62162 -23.85045,-46.62247 -23.85046,-46.62276 -23.85089,-46.62402 -23.8509,-46.62434 -23.85018,-46.62494 -23.8517,-46.62596 -23.85228,-46.62668 -23.85181,-46.62651 -23.85257,-46.62855 -23.85316,-46.62945 -23.85292,-46.62968 -23.8524,-46.62858 -23.85163,-46.62925 -23.85112,-46.62877 -23.85035,-46.63014 -23.85082,-46.6306 -23.84996,-46.6297 -23.84877,-46.62855 -23.84834,-46.63028 -23.84844,-46.63146 -23.849,-46.63055 -23.84676,-46.63154 -23.84516,-46.63069 -23.84468,-46.63085 -23.84308,-46.63016 -23.84228,-46.6286 -23.84198,-46.62765 -23.84255,-46.62412 -23.84125,-46.6232 -23.84184,-46.62393 -23.84097,-46.62633 -23.84098,-46.62786 -23.84028,-46.62825 -23.83885,-46.62663 -23.83744,-46.62893 -23.83746,-46.62857 -23.83625,-46.62884 -23.83358,-46.62861 -23.83274,-46.62818 -23.83261,-46.6292 -23.83261,-46.62943 -23.83214,-46.62861 -23.83175,-46.62824 -23.83246,-46.62634 -23.83182,-46.6241 -23.83336,-46.62371 -23.83316,-46.62544 -23.8307,-46.62579 -23.82961,-46.62402 -23.8262,-46.62255 -23.82443,-46.62031 -23.82261,-46.62035 -23.82071,-46.61997 -23.81977,-46.61922 -23.81946,-46.61794 -23.8206,-46.61753 -23.82167,-46.61737 -23.82339,-46.61814 -23.82649,-46.61822 -23.8292,-46.61713 -23.82864,-46.61626 -23.82546,-46.61574 -23.82471,-46.61497 -23.82443,-46.6134 -23.82637,-46.61332 -23.82848,-46.61235 -23.82631,-46.61115 -23.82698,-46.61033 -23.82694,-46.60901 -23.82795,-46.60791 -23.83077,-46.60883 -23.83349,-46.60816 -23.83601,-46.60848 -23.83851,-46.60781 -23.83954,-46.60718 -23.84204,-46.60568 -23.84258,-46.60526 -23.84411,-46.60449 -23.84403,-46.60212 -23.84504,-46.59989 -23.84412,-46.59772 -23.84483,-46.59332 -23.84246,-46.59177 -23.84096,-46.59158 -23.84022,-46.59048 -23.83946,-46.58874 -23.83906,-46.5891 -23.84262,-46.58998 -23.84482,-46.58901 -23.84799,-46.58838 -23.84805,-46.588 -23.84864,-46.58871 -23.85051,-46.58708 -23.85396,-46.58629 -23.85394,-46.58542 -23.8554,-46.58533 -23.85619,-46.58593 -23.85745,-46.58532 -23.85891,-46.58397 -23.86015,-46.58412 -23.86086,-46.58344 -23.8628,-46.58387 -23.86393,-46.58223 -23.86506,-46.58201 -23.86707,-46.5844 -23.86849,-46.58355 -23.87181,-46.58428 -23.87551,-46.58605 -23.87621,-46.59407 -23.88101,-46.59459 -23.8809,-46.59982 -23.88429,-46.60034 -23.88723,-46.60101 -23.88824,-46.60086 -23.88946,-46.60195 -23.89013,-46.60122 -23.89123,-46.60177 -23.89163,-46.60165 -23.89263,-46.60079 -23.89345,-46.59689 -23.89392,-46.59582 -23.89592,-46.59389 -23.89637,-46.59299 -23.89722,-46.59185 -23.89677,-46.59058 -23.89725,-46.58439 -23.90571,-46.59379 -23.91897,-46.59862 -23.92685,-46.60915 -23.9224,-46.60914 -23.92025,-46.60998 -23.91937,-46.61007 -23.9185,-46.6087 -23.91589,-46.60867 -23.91519,-46.61029 -23.91447,-46.6119 -23.91428,-46.61156 -23.91261,-46.61198 -23.91161,-46.61161 -23.91071,-46.61278 -23.90868,-46.60876 -23.90474)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'curucuto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Demarchi', 'demarchi', 'sp-sao-bernardo-do-campo-demarchi', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55947 -23.72907,-46.56054 -23.72795,-46.56051 -23.72635,-46.55703 -23.72593,-46.55308 -23.7232,-46.54257 -23.73673,-46.54024 -23.74447,-46.54122 -23.7444,-46.54427 -23.7457,-46.55372 -23.74589,-46.55397 -23.746,-46.55376 -23.74703,-46.5556 -23.7471,-46.55773 -23.74919,-46.55757 -23.74943,-46.55932 -23.75057,-46.56021 -23.75272,-46.56134 -23.75202,-46.56475 -23.75068,-46.57208 -23.7509,-46.57283 -23.75033,-46.57309 -23.75057,-46.57547 -23.74876,-46.57512 -23.74809,-46.57545 -23.74774,-46.57309 -23.74625,-46.56752 -23.73938,-46.56681 -23.73867,-46.5665 -23.73884,-46.56629 -23.73633,-46.5668 -23.73493,-46.56654 -23.73443,-46.56511 -23.73417,-46.56201 -23.7347,-46.56145 -23.73336,-46.55946 -23.73336,-46.55757 -23.732,-46.55967 -23.73136,-46.55986 -23.72909,-46.55947 -23.72907)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'demarchi'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Alvarenga', 'dos-alvarenga', 'sp-sao-bernardo-do-campo-dos-alvarenga', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59532 -23.75406,-46.59688 -23.75416,-46.59804 -23.75516,-46.59959 -23.75584,-46.60117 -23.75736,-46.60164 -23.75738,-46.60212 -23.75672,-46.60256 -23.75766,-46.60362 -23.75754,-46.60356 -23.75792,-46.60248 -23.75814,-46.6024 -23.75869,-46.60278 -23.75978,-46.60324 -23.75984,-46.60324 -23.76093,-46.60454 -23.76081,-46.60339 -23.762,-46.60405 -23.76343,-46.60493 -23.76387,-46.60723 -23.76456,-46.60818 -23.76433,-46.60889 -23.76397,-46.60895 -23.76339,-46.60763 -23.76216,-46.60905 -23.76265,-46.60936 -23.76195,-46.60979 -23.76317,-46.6105 -23.76353,-46.61153 -23.76295,-46.61174 -23.76174,-46.61401 -23.76183,-46.61516 -23.76136,-46.61494 -23.76041,-46.61031 -23.75905,-46.6119 -23.75895,-46.61233 -23.75861,-46.61331 -23.75902,-46.6148 -23.75892,-46.61444 -23.75633,-46.61271 -23.75489,-46.60939 -23.75529,-46.60932 -23.75503,-46.61117 -23.75395,-46.61079 -23.75239,-46.61057 -23.75207,-46.60964 -23.75203,-46.60782 -23.74987,-46.60654 -23.7499,-46.60711 -23.74849,-46.60606 -23.74739,-46.60504 -23.74708,-46.60472 -23.74648,-46.60516 -23.74649,-46.60475 -23.74599,-46.6054 -23.74536,-46.60494 -23.74431,-46.60692 -23.7458,-46.60809 -23.74576,-46.60855 -23.74534,-46.60837 -23.74446,-46.61044 -23.74387,-46.60948 -23.74551,-46.61031 -23.74622,-46.61092 -23.74815,-46.61288 -23.7494,-46.61279 -23.74983,-46.6136 -23.75021,-46.61384 -23.75095,-46.61564 -23.75099,-46.61674 -23.7504,-46.61706 -23.74973,-46.61766 -23.75005,-46.61797 -23.75113,-46.61723 -23.75108,-46.61648 -23.75163,-46.6159 -23.75337,-46.61641 -23.75382,-46.61715 -23.75331,-46.6169 -23.75429,-46.61741 -23.75503,-46.61786 -23.75502,-46.61801 -23.75434,-46.61838 -23.75474,-46.61821 -23.75532,-46.61877 -23.75559,-46.61849 -23.75597,-46.61871 -23.75637,-46.61798 -23.75633,-46.61811 -23.75758,-46.6188 -23.75749,-46.61878 -23.75825,-46.61936 -23.75808,-46.61894 -23.75891,-46.61994 -23.76002,-46.6209 -23.76015,-46.62155 -23.75876,-46.62108 -23.75804,-46.62179 -23.75801,-46.62239 -23.75689,-46.62327 -23.75658,-46.62301 -23.75838,-46.62233 -23.75977,-46.62246 -23.76068,-46.62292 -23.76128,-46.62469 -23.76134,-46.62416 -23.76238,-46.62445 -23.76315,-46.62516 -23.76401,-46.62627 -23.76389,-46.62814 -23.76018,-46.62809 -23.75794,-46.62921 -23.7587,-46.63032 -23.75816,-46.63062 -23.75852,-46.63016 -23.75966,-46.63134 -23.76034,-46.63238 -23.76022,-46.63298 -23.75933,-46.63207 -23.75866,-46.63195 -23.75808,-46.63218 -23.75734,-46.63327 -23.75679,-46.63354 -23.7561,-46.63524 -23.75661,-46.63675 -23.75579,-46.63912 -23.75604,-46.64137 -23.75531,-46.64086 -23.75422,-46.64002 -23.75433,-46.63935 -23.75371,-46.63912 -23.75329,-46.6394 -23.75212,-46.63859 -23.75112,-46.63772 -23.7506,-46.63504 -23.75054,-46.63699 -23.74956,-46.63912 -23.7501,-46.64083 -23.74937,-46.64131 -23.74797,-46.64093 -23.74674,-46.63963 -23.74613,-46.63963 -23.74577,-46.6407 -23.74505,-46.64153 -23.74347,-46.64144 -23.74219,-46.64081 -23.74158,-46.64062 -23.74073,-46.63746 -23.7401,-46.63667 -23.74026,-46.63564 -23.74154,-46.63571 -23.73982,-46.63528 -23.7395,-46.63167 -23.73918,-46.6316 -23.73859,-46.63409 -23.73809,-46.63948 -23.73882,-46.64185 -23.73814,-46.64354 -23.73607,-46.64559 -23.73462,-46.64539 -23.73425,-46.64402 -23.7344,-46.6421 -23.73546,-46.64197 -23.73436,-46.64259 -23.73443,-46.64274 -23.7338,-46.64431 -23.73366,-46.64712 -23.73253,-46.64752 -23.73186,-46.64394 -23.73192,-46.64284 -23.73219,-46.63985 -23.73168,-46.6385 -23.73383,-46.636 -23.73383,-46.63411 -23.73616,-46.63101 -23.73509,-46.63037 -23.73559,-46.62913 -23.73533,-46.62861 -23.73549,-46.62758 -23.73683,-46.62645 -23.73683,-46.62608 -23.73739,-46.62464 -23.73596,-46.62093 -23.73838,-46.6191 -23.73907,-46.61908 -23.73872,-46.61736 -23.73754,-46.61621 -23.73818,-46.61268 -23.73789,-46.61138 -23.73737,-46.60934 -23.73395,-46.60834 -23.73312,-46.6076 -23.73351,-46.60542 -23.73123,-46.59931 -23.74119,-46.59858 -23.74084,-46.59798 -23.73923,-46.59683 -23.73955,-46.59408 -23.73918,-46.59251 -23.7394,-46.59191 -23.73889,-46.59097 -23.73673,-46.59174 -23.73505,-46.59232 -23.73132,-46.59123 -23.73212,-46.58924 -23.73579,-46.58521 -23.73477,-46.58155 -23.73545,-46.58117 -23.73954,-46.58081 -23.74021,-46.58135 -23.74039,-46.58023 -23.74159,-46.57832 -23.74238,-46.57859 -23.74278,-46.57762 -23.74334,-46.57817 -23.7437,-46.578 -23.74453,-46.57618 -23.74571,-46.57691 -23.74614,-46.57488 -23.74747,-46.57736 -23.74844,-46.58225 -23.74886,-46.58466 -23.75049,-46.58567 -23.75281,-46.58687 -23.76363,-46.59193 -23.76333,-46.59695 -23.7658,-46.59736 -23.76534,-46.59696 -23.76512,-46.59721 -23.76451,-46.5955 -23.76343,-46.59597 -23.76263,-46.59733 -23.76257,-46.59961 -23.7636,-46.60123 -23.7636,-46.60195 -23.76321,-46.60095 -23.75929,-46.60051 -23.75909,-46.60026 -23.75829,-46.59795 -23.7566,-46.59746 -23.75569,-46.59583 -23.755,-46.59532 -23.75406)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-alvarenga'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Casa', 'dos-casa', 'sp-sao-bernardo-do-campo-dos-casa', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56681 -23.73867,-46.5735 -23.74657,-46.57488 -23.74747,-46.57691 -23.74614,-46.57618 -23.74571,-46.578 -23.74453,-46.57817 -23.7437,-46.57762 -23.74334,-46.57859 -23.74278,-46.57832 -23.74238,-46.58023 -23.74159,-46.58135 -23.74039,-46.58081 -23.74021,-46.58117 -23.73954,-46.58164 -23.73476,-46.58209 -23.73434,-46.58157 -23.73318,-46.57857 -23.73149,-46.57789 -23.72889,-46.57726 -23.72819,-46.57533 -23.72803,-46.57021 -23.7289,-46.57013 -23.72667,-46.56051 -23.72635,-46.56054 -23.72795,-46.55947 -23.72907,-46.55986 -23.72909,-46.55983 -23.73108,-46.55923 -23.73171,-46.55757 -23.732,-46.55946 -23.73336,-46.56145 -23.73336,-46.56201 -23.7347,-46.56483 -23.73419,-46.56644 -23.73434,-46.5668 -23.73493,-46.5663 -23.73705,-46.5665 -23.73884,-46.56681 -23.73867)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-casa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Finco', 'dos-finco', 'sp-sao-bernardo-do-campo-dos-finco', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.54082 -23.80013,-46.5403 -23.80068,-46.53983 -23.80343,-46.54161 -23.80502,-46.54282 -23.80493,-46.54287 -23.80531,-46.54355 -23.80323,-46.54312 -23.80267,-46.54347 -23.80262,-46.54462 -23.80284,-46.54523 -23.80377,-46.54635 -23.80408,-46.5474 -23.8055,-46.54898 -23.80562,-46.54872 -23.80494,-46.54596 -23.80317,-46.5457 -23.80206,-46.54508 -23.80145,-46.54628 -23.79963,-46.54636 -23.80125,-46.54771 -23.803,-46.54832 -23.80249,-46.549 -23.80275,-46.54941 -23.80214,-46.55054 -23.80204,-46.55112 -23.80096,-46.5501 -23.79979,-46.55113 -23.79952,-46.55169 -23.79846,-46.55154 -23.79975,-46.55191 -23.8002,-46.55199 -23.80144,-46.55249 -23.80184,-46.55308 -23.80151,-46.55455 -23.79869,-46.55338 -23.80314,-46.55357 -23.80353,-46.55385 -23.80347,-46.5538 -23.80268,-46.55491 -23.8018,-46.55603 -23.80231,-46.55663 -23.80209,-46.55734 -23.80163,-46.55839 -23.79963,-46.55813 -23.79915,-46.55697 -23.79923,-46.55668 -23.79888,-46.55985 -23.79562,-46.55796 -23.79547,-46.55709 -23.7965,-46.55641 -23.79657,-46.55687 -23.79576,-46.55657 -23.79533,-46.55578 -23.79486,-46.55441 -23.79488,-46.55551 -23.79421,-46.55682 -23.79424,-46.55748 -23.79468,-46.55818 -23.79446,-46.55855 -23.79365,-46.55935 -23.7943,-46.55955 -23.79372,-46.56019 -23.79388,-46.56046 -23.79273,-46.56097 -23.79328,-46.56177 -23.79319,-46.56195 -23.79268,-46.56123 -23.79159,-46.56163 -23.79111,-46.56272 -23.79208,-46.56435 -23.79121,-46.56529 -23.79131,-46.56542 -23.79045,-46.56613 -23.79098,-46.56858 -23.7901,-46.56866 -23.78937,-46.56812 -23.78895,-46.56894 -23.7883,-46.56894 -23.78735,-46.56845 -23.78691,-46.56886 -23.78647,-46.56877 -23.78567,-46.56741 -23.78529,-46.56531 -23.78714,-46.56554 -23.78573,-46.56499 -23.78488,-46.56264 -23.78483,-46.56132 -23.78558,-46.5609 -23.78504,-46.55949 -23.78515,-46.55894 -23.78648,-46.55803 -23.78603,-46.55685 -23.78626,-46.55736 -23.78811,-46.55622 -23.78761,-46.55571 -23.78834,-46.5568 -23.78969,-46.55558 -23.78943,-46.55457 -23.79078,-46.55341 -23.79227,-46.55306 -23.79221,-46.55426 -23.78863,-46.5541 -23.7878,-46.55326 -23.78745,-46.55367 -23.78629,-46.55336 -23.78576,-46.55277 -23.78552,-46.55171 -23.78589,-46.55072 -23.78867,-46.55027 -23.78903,-46.55035 -23.78561,-46.54848 -23.78531,-46.54801 -23.78579,-46.5482 -23.78746,-46.54709 -23.78715,-46.54612 -23.78801,-46.54588 -23.78733,-46.54681 -23.78583,-46.54623 -23.78541,-46.54536 -23.78611,-46.54488 -23.78868,-46.54383 -23.78983,-46.54401 -23.79083,-46.54475 -23.7914,-46.54417 -23.79131,-46.54449 -23.79208,-46.5439 -23.79144,-46.54334 -23.7915,-46.54237 -23.79374,-46.54202 -23.79337,-46.54232 -23.79266,-46.54206 -23.79052,-46.54145 -23.79013,-46.53896 -23.79038,-46.53853 -23.78994,-46.53894 -23.78938,-46.54039 -23.78926,-46.54205 -23.78843,-46.54221 -23.7874,-46.54187 -23.78682,-46.54337 -23.78584,-46.54333 -23.78459,-46.54269 -23.78388,-46.54153 -23.78353,-46.54209 -23.78264,-46.54072 -23.7809,-46.53945 -23.78133,-46.53695 -23.78327,-46.53471 -23.78386,-46.53455 -23.78447,-46.53371 -23.78494,-46.53203 -23.78523,-46.5317 -23.78561,-46.53209 -23.78561,-46.53132 -23.78637,-46.5294 -23.78758,-46.53116 -23.78895,-46.5333 -23.79196,-46.53015 -23.79358,-46.52879 -23.79484,-46.52867 -23.79566,-46.52893 -23.79652,-46.52972 -23.79719,-46.53176 -23.79668,-46.53145 -23.79861,-46.53269 -23.79869,-46.53208 -23.79919,-46.53178 -23.80075,-46.53273 -23.80228,-46.53465 -23.80115,-46.53428 -23.8026,-46.53356 -23.80356,-46.53413 -23.8046,-46.53342 -23.80496,-46.53344 -23.80595,-46.53539 -23.806,-46.53648 -23.80196,-46.53721 -23.80124,-46.53752 -23.80134,-46.53756 -23.80282,-46.53707 -23.8037,-46.53691 -23.80556,-46.53758 -23.80619,-46.53853 -23.80566,-46.53885 -23.80408,-46.53858 -23.80318,-46.53924 -23.80142,-46.54082 -23.80013)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-finco'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Dos Imigrantes', 'dos-imigrantes', 'sp-sao-bernardo-do-campo-dos-imigrantes', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58439 -23.90571,-46.59058 -23.89725,-46.59185 -23.89677,-46.59299 -23.89722,-46.59389 -23.89637,-46.59582 -23.89592,-46.59624 -23.89541,-46.59567 -23.895,-46.59466 -23.89499,-46.59441 -23.89364,-46.59316 -23.8931,-46.59239 -23.89348,-46.59203 -23.89427,-46.59076 -23.89378,-46.58967 -23.89425,-46.58707 -23.89349,-46.5855 -23.89388,-46.58498 -23.89362,-46.58322 -23.89448,-46.58132 -23.89439,-46.57779 -23.89539,-46.57659 -23.89617,-46.57513 -23.89592,-46.57298 -23.89361,-46.57047 -23.88778,-46.56959 -23.88758,-46.56823 -23.88652,-46.56599 -23.8874,-46.56721 -23.88387,-46.56283 -23.87862,-46.55662 -23.87884,-46.55593 -23.87964,-46.55456 -23.88426,-46.55351 -23.88578,-46.55262 -23.88561,-46.54727 -23.8811,-46.54693 -23.88166,-46.54737 -23.88285,-46.54678 -23.88315,-46.54642 -23.88584,-46.54589 -23.88698,-46.54512 -23.88655,-46.54506 -23.88185,-46.54455 -23.88113,-46.54439 -23.8793,-46.54394 -23.87885,-46.54294 -23.87875,-46.54114 -23.88013,-46.5404 -23.88118,-46.54046 -23.88186,-46.54004 -23.88192,-46.54086 -23.88309,-46.53871 -23.88513,-46.53856 -23.88595,-46.53704 -23.88675,-46.53778 -23.88509,-46.53759 -23.88402,-46.5382 -23.88362,-46.53826 -23.88209,-46.53577 -23.88215,-46.53405 -23.88337,-46.53445 -23.88208,-46.5332 -23.88137,-46.53347 -23.88096,-46.53456 -23.88057,-46.53611 -23.88104,-46.5067 -23.85277,-46.50437 -23.85122,-46.50388 -23.85603,-46.50271 -23.85871,-46.49605 -23.86489,-46.4929 -23.86955,-46.48956 -23.87166,-46.49006 -23.87325,-46.4915 -23.87431,-46.48946 -23.87524,-46.48897 -23.87676,-46.48772 -23.87782,-46.48797 -23.88089,-46.48717 -23.88266,-46.48769 -23.88456,-46.48981 -23.88779,-46.49262 -23.89039,-46.493 -23.89192,-46.49313 -23.89596,-46.49615 -23.89913,-46.49742 -23.90147,-46.49912 -23.90238,-46.50086 -23.90238,-46.50378 -23.90478,-46.50551 -23.90442,-46.50656 -23.90484,-46.50906 -23.90415,-46.51248 -23.90438,-46.51413 -23.90498,-46.51501 -23.90587,-46.51715 -23.90496,-46.51977 -23.90524,-46.5211 -23.90709,-46.52242 -23.90775,-46.52164 -23.90911,-46.52247 -23.90987,-46.52269 -23.91118,-46.52088 -23.91096,-46.52078 -23.9115,-46.52128 -23.91225,-46.52303 -23.91325,-46.52436 -23.91336,-46.52605 -23.91576,-46.53211 -23.91746,-46.53325 -23.9187,-46.53359 -23.91981,-46.53474 -23.92021,-46.53405 -23.92126,-46.53514 -23.9231,-46.53653 -23.92343,-46.53711 -23.92401,-46.53871 -23.92361,-46.54061 -23.92356,-46.54387 -23.92626,-46.54455 -23.92737,-46.54375 -23.92837,-46.54568 -23.93015,-46.54653 -23.93031,-46.54827 -23.92973,-46.548 -23.93154,-46.54838 -23.93324,-46.54916 -23.93415,-46.55029 -23.9346,-46.55072 -23.93636,-46.5518 -23.93636,-46.55221 -23.93698,-46.55187 -23.93913,-46.55217 -23.9404,-46.55637 -23.94146,-46.5569 -23.94351,-46.55873 -23.94628,-46.56041 -23.94733,-46.56097 -23.9465,-46.56348 -23.94859,-46.56434 -23.95064,-46.56431 -23.95271,-46.56514 -23.95347,-46.56674 -23.9542,-46.56766 -23.95376,-46.56764 -23.95105,-46.56616 -23.94969,-46.56738 -23.9495,-46.56726 -23.94818,-46.56763 -23.94758,-46.56967 -23.94679,-46.56977 -23.94867,-46.57135 -23.95249,-46.57247 -23.95331,-46.57531 -23.95394,-46.57739 -23.95701,-46.57857 -23.95678,-46.58029 -23.95577,-46.58152 -23.95679,-46.58245 -23.95852,-46.5848 -23.95958,-46.58486 -23.96047,-46.5853 -23.96084,-46.58826 -23.96136,-46.58867 -23.96231,-46.5893 -23.96259,-46.59224 -23.96295,-46.59527 -23.96535,-46.59594 -23.96523,-46.59636 -23.96414,-46.5973 -23.96344,-46.60029 -23.96356,-46.6053 -23.96546,-46.60697 -23.96561,-46.60843 -23.96716,-46.60937 -23.96764,-46.61195 -23.96776,-46.61159 -23.9665,-46.61048 -23.96607,-46.61107 -23.96549,-46.61081 -23.96496,-46.60941 -23.96461,-46.6082 -23.96364,-46.6086 -23.96233,-46.60829 -23.96147,-46.61018 -23.9604,-46.60948 -23.95979,-46.60823 -23.95984,-46.60884 -23.95896,-46.60787 -23.95845,-46.60653 -23.95695,-46.60739 -23.95598,-46.60709 -23.95386,-46.61124 -23.95087,-46.61096 -23.94996,-46.61011 -23.94993,-46.6092 -23.94881,-46.60777 -23.94846,-46.60748 -23.94687,-46.60783 -23.94584,-46.60712 -23.94479,-46.60878 -23.94132,-46.60787 -23.9406,-46.60708 -23.93886,-46.60829 -23.93722,-46.60984 -23.93697,-46.61135 -23.9379,-46.61301 -23.93809,-46.61385 -23.93691,-46.61565 -23.93667,-46.61645 -23.93545,-46.6162 -23.93491,-46.61688 -23.93356,-46.61672 -23.93085,-46.6164 -23.9306,-46.61389 -23.93151,-46.61313 -23.9302,-46.61171 -23.92959,-46.61162 -23.92804,-46.61078 -23.92758,-46.60937 -23.92771,-46.60969 -23.92619,-46.61077 -23.92461,-46.60921 -23.9233,-46.60915 -23.9224,-46.59862 -23.92685,-46.59379 -23.91897,-46.58439 -23.90571)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'dos-imigrantes'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Ferrazópolis', 'ferrazopolis', 'sp-sao-bernardo-do-campo-ferrazopolis', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53296 -23.72903,-46.53381 -23.73003,-46.53442 -23.72989,-46.5349 -23.73123,-46.53397 -23.73107,-46.53352 -23.73138,-46.53358 -23.73278,-46.5339 -23.73298,-46.53435 -23.7351,-46.53421 -23.73563,-46.53173 -23.73748,-46.5315 -23.73892,-46.53033 -23.73891,-46.53021 -23.74077,-46.53475 -23.74108,-46.53527 -23.74171,-46.53629 -23.74178,-46.53802 -23.74007,-46.53846 -23.73974,-46.53897 -23.74055,-46.53939 -23.74029,-46.53942 -23.7412,-46.53992 -23.73969,-46.54028 -23.74215,-46.54095 -23.74229,-46.54257 -23.73673,-46.55193 -23.72442,-46.54941 -23.7228,-46.54939 -23.72202,-46.54884 -23.72155,-46.54501 -23.72248,-46.53813 -23.72181,-46.53321 -23.72549,-46.53128 -23.72754,-46.53296 -23.72903)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'ferrazopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Independência', 'independencia', 'sp-sao-bernardo-do-campo-independencia', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57903 -23.69612,-46.57793 -23.69757,-46.57386 -23.71166,-46.58619 -23.71175,-46.58844 -23.70837,-46.58962 -23.70562,-46.59064 -23.70461,-46.5898 -23.70241,-46.58996 -23.70121,-46.58915 -23.70012,-46.58842 -23.69972,-46.58879 -23.69852,-46.58797 -23.69733,-46.58652 -23.69667,-46.5844 -23.69388,-46.5811 -23.69256,-46.57919 -23.69074,-46.58001 -23.69459,-46.57903 -23.69612)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'independencia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Jordanópolis', 'jordanopolis', 'sp-sao-bernardo-do-campo-jordanopolis', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56626 -23.68531,-46.56475 -23.68965,-46.56615 -23.68995,-46.57332 -23.68948,-46.57919 -23.69074,-46.57868 -23.68921,-46.58019 -23.68485,-46.57995 -23.68321,-46.5787 -23.68061,-46.57937 -23.67843,-46.58064 -23.67721,-46.5804 -23.67658,-46.57926 -23.67585,-46.57761 -23.67233,-46.57081 -23.67218,-46.56626 -23.68531)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'jordanopolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Montanhão', 'montanhao', 'sp-sao-bernardo-do-campo-montanhao', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53047 -23.74089,-46.53021 -23.74077,-46.53033 -23.73891,-46.5315 -23.73892,-46.53173 -23.73748,-46.53421 -23.73563,-46.53422 -23.73415,-46.53358 -23.73278,-46.53352 -23.73138,-46.53397 -23.73107,-46.5349 -23.73123,-46.53442 -23.72989,-46.53381 -23.73003,-46.53128 -23.72754,-46.53286 -23.72585,-46.52954 -23.72399,-46.52776 -23.72395,-46.52643 -23.72242,-46.52817 -23.72049,-46.52719 -23.71891,-46.52812 -23.71844,-46.52805 -23.71814,-46.52936 -23.71702,-46.52977 -23.71605,-46.52955 -23.71549,-46.52984 -23.71497,-46.53014 -23.7151,-46.5298 -23.7148,-46.53023 -23.71364,-46.53115 -23.71297,-46.53054 -23.71178,-46.53086 -23.71007,-46.53044 -23.70936,-46.53324 -23.70696,-46.53281 -23.70633,-46.53015 -23.70751,-46.52578 -23.70794,-46.52444 -23.71052,-46.5233 -23.711,-46.52299 -23.71019,-46.52077 -23.71079,-46.52101 -23.71168,-46.52047 -23.71167,-46.52186 -23.71472,-46.51854 -23.71793,-46.51764 -23.71931,-46.51746 -23.72189,-46.51839 -23.72383,-46.51763 -23.72465,-46.51688 -23.72781,-46.51784 -23.73116,-46.51957 -23.73316,-46.52037 -23.73508,-46.51775 -23.7377,-46.51848 -23.74003,-46.51754 -23.7422,-46.51955 -23.74477,-46.52111 -23.74582,-46.52305 -23.74609,-46.52556 -23.74563,-46.52644 -23.74589,-46.52756 -23.74708,-46.52792 -23.74839,-46.52624 -23.74892,-46.52483 -23.74987,-46.52266 -23.75009,-46.52121 -23.74909,-46.51906 -23.74917,-46.51798 -23.74804,-46.51487 -23.74773,-46.51355 -23.74678,-46.51216 -23.74761,-46.51133 -23.74757,-46.50931 -23.74664,-46.50753 -23.74516,-46.507 -23.74374,-46.50646 -23.74332,-46.50401 -23.74479,-46.50232 -23.74501,-46.50125 -23.74624,-46.49937 -23.74603,-46.49653 -23.74782,-46.49556 -23.74958,-46.49605 -23.75036,-46.49507 -23.75147,-46.49412 -23.75396,-46.49553 -23.75571,-46.49654 -23.75472,-46.49609 -23.75587,-46.49718 -23.75634,-46.49746 -23.7558,-46.49816 -23.75647,-46.50167 -23.75349,-46.50238 -23.75312,-46.50273 -23.75334,-46.50217 -23.75401,-46.50252 -23.7547,-46.50034 -23.75626,-46.49969 -23.75828,-46.50001 -23.75894,-46.50092 -23.75934,-46.50211 -23.75778,-46.50248 -23.75778,-46.50192 -23.75879,-46.503 -23.75976,-46.50215 -23.76003,-46.50219 -23.76143,-46.50392 -23.76145,-46.50399 -23.76188,-46.50502 -23.76203,-46.50588 -23.76184,-46.50522 -23.76412,-46.50704 -23.76576,-46.50761 -23.76575,-46.50787 -23.76488,-46.50679 -23.7635,-46.50736 -23.76298,-46.50852 -23.75999,-46.50822 -23.75864,-46.50755 -23.75797,-46.50826 -23.75756,-46.50905 -23.75616,-46.50942 -23.75637,-46.50887 -23.75784,-46.50937 -23.76082,-46.50867 -23.76298,-46.50912 -23.76693,-46.50986 -23.76681,-46.51025 -23.76597,-46.51057 -23.76634,-46.51032 -23.76689,-46.51065 -23.76709,-46.51173 -23.7668,-46.51173 -23.76531,-46.51103 -23.76388,-46.51073 -23.76179,-46.51087 -23.76158,-46.51156 -23.76313,-46.5124 -23.76281,-46.51308 -23.75836,-46.51418 -23.76012,-46.5149 -23.76012,-46.51538 -23.75941,-46.51557 -23.76039,-46.51597 -23.76058,-46.51745 -23.76008,-46.51804 -23.75939,-46.51755 -23.75657,-46.51847 -23.75674,-46.51897 -23.7595,-46.51945 -23.75982,-46.52068 -23.75897,-46.52063 -23.75973,-46.52111 -23.75969,-46.5212 -23.76077,-46.52277 -23.76189,-46.52481 -23.76033,-46.52517 -23.75908,-46.52563 -23.76048,-46.52701 -23.76087,-46.52532 -23.76087,-46.525 -23.76319,-46.52533 -23.76356,-46.52677 -23.76333,-46.52718 -23.76532,-46.52781 -23.76541,-46.52859 -23.76491,-46.53039 -23.76294,-46.53009 -23.76489,-46.52924 -23.76597,-46.52933 -23.76664,-46.52966 -23.7672,-46.53124 -23.76645,-46.53146 -23.76662,-46.5311 -23.76715,-46.53186 -23.76852,-46.53308 -23.76792,-46.53324 -23.76889,-46.534 -23.7696,-46.53441 -23.76795,-46.53386 -23.76142,-46.53459 -23.75807,-46.53395 -23.75588,-46.53398 -23.75465,-46.53922 -23.74707,-46.54082 -23.74226,-46.54028 -23.74215,-46.53983 -23.73963,-46.53942 -23.7412,-46.53939 -23.74029,-46.53897 -23.74055,-46.53846 -23.73974,-46.53629 -23.74178,-46.53527 -23.74171,-46.53475 -23.74108,-46.53047 -23.74089)),((-46.51758 -23.70892,-46.51727 -23.70974,-46.52028 -23.71139,-46.52044 -23.71015,-46.51758 -23.70892)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'montanhao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Nova Petrópolis', 'nova-petropolis', 'sp-sao-bernardo-do-campo-nova-petropolis', true, 22)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53776 -23.71256,-46.54133 -23.71045,-46.54221 -23.70935,-46.54437 -23.71083,-46.54699 -23.7077,-46.55072 -23.70558,-46.55135 -23.69937,-46.54976 -23.70001,-46.54773 -23.70007,-46.53375 -23.70665,-46.53044 -23.70936,-46.53086 -23.71007,-46.53074 -23.71085,-46.53054 -23.71178,-46.53115 -23.71297,-46.53023 -23.71364,-46.5298 -23.7148,-46.53014 -23.7151,-46.52984 -23.71497,-46.52955 -23.71549,-46.5298 -23.7157,-46.52944 -23.71687,-46.52805 -23.71814,-46.52812 -23.71844,-46.52719 -23.71891,-46.52817 -23.72049,-46.53087 -23.71825,-46.53244 -23.71778,-46.53283 -23.71643,-46.53371 -23.7159,-46.53304 -23.71526,-46.53451 -23.71546,-46.53776 -23.71256)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'nova-petropolis'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Paulicéia', 'pauliceia', 'sp-sao-bernardo-do-campo-pauliceia', true, 23)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.59235 -23.67654,-46.60006 -23.67077,-46.59901 -23.66907,-46.59911 -23.66829,-46.59814 -23.66709,-46.59633 -23.66343,-46.59271 -23.66209,-46.58992 -23.65997,-46.58953 -23.65946,-46.5882 -23.65919,-46.58467 -23.65465,-46.58243 -23.65801,-46.57671 -23.65773,-46.57081 -23.67218,-46.57761 -23.67233,-46.57751 -23.67198,-46.57899 -23.67277,-46.58303 -23.67248,-46.58614 -23.67386,-46.58845 -23.67642,-46.59056 -23.67679,-46.59134 -23.6773,-46.59235 -23.67654)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'pauliceia'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Planalto', 'planalto', 'sp-sao-bernardo-do-campo-planalto', true, 24)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57521 -23.70754,-46.57793 -23.69757,-46.58001 -23.69459,-46.57919 -23.69074,-46.57332 -23.68948,-46.5701 -23.68962,-46.56615 -23.68995,-46.56492 -23.6897,-46.5613 -23.70039,-46.56125 -23.70354,-46.56088 -23.70485,-46.5614 -23.7049,-46.56142 -23.71133,-46.57371 -23.71171,-46.57521 -23.70754)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'planalto'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rio Grande', 'rio-grande', 'sp-sao-bernardo-do-campo-rio-grande', true, 25)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53126 -23.79298,-46.5333 -23.79196,-46.53116 -23.78895,-46.5294 -23.78758,-46.53209 -23.78561,-46.5317 -23.78561,-46.53244 -23.78504,-46.53227 -23.78469,-46.53261 -23.78426,-46.53486 -23.78246,-46.53621 -23.78187,-46.53726 -23.78078,-46.53605 -23.77863,-46.53533 -23.77824,-46.53389 -23.7798,-46.53332 -23.77839,-46.53372 -23.77748,-46.53351 -23.7767,-46.53145 -23.77595,-46.5304 -23.77607,-46.53002 -23.77488,-46.5292 -23.77486,-46.52463 -23.77721,-46.52466 -23.77899,-46.52357 -23.77859,-46.52322 -23.77883,-46.52328 -23.78044,-46.52263 -23.78086,-46.52152 -23.77987,-46.52081 -23.77974,-46.51976 -23.77993,-46.5187 -23.78082,-46.52355 -23.78569,-46.51175 -23.79603,-46.51093 -23.79769,-46.50992 -23.80452,-46.51084 -23.80543,-46.51117 -23.80401,-46.51073 -23.8018,-46.51151 -23.79721,-46.51206 -23.79816,-46.51186 -23.7995,-46.51215 -23.80057,-46.5132 -23.80006,-46.51465 -23.79841,-46.51412 -23.80022,-46.51241 -23.80163,-46.51281 -23.80282,-46.51505 -23.80167,-46.5143 -23.8025,-46.51438 -23.80291,-46.51528 -23.80279,-46.51594 -23.80344,-46.51624 -23.80316,-46.51755 -23.80351,-46.51779 -23.80301,-46.51723 -23.80256,-46.51805 -23.80234,-46.51796 -23.80167,-46.51703 -23.80034,-46.51762 -23.80004,-46.51759 -23.79749,-46.51807 -23.79752,-46.51879 -23.79611,-46.51878 -23.79524,-46.51927 -23.79626,-46.51865 -23.79694,-46.51803 -23.79879,-46.51812 -23.80027,-46.51883 -23.80096,-46.51964 -23.80063,-46.51962 -23.80017,-46.52051 -23.79948,-46.52139 -23.79758,-46.52219 -23.79688,-46.52118 -23.80007,-46.52228 -23.80051,-46.52066 -23.80084,-46.52054 -23.80195,-46.52019 -23.80221,-46.52031 -23.80328,-46.52146 -23.80281,-46.52102 -23.80481,-46.5222 -23.80485,-46.52289 -23.80444,-46.52331 -23.80364,-46.52306 -23.80319,-46.52422 -23.80286,-46.52535 -23.80059,-46.52526 -23.80256,-46.52347 -23.80598,-46.52428 -23.80601,-46.52475 -23.8049,-46.52586 -23.80517,-46.52737 -23.80396,-46.52763 -23.8048,-46.52679 -23.80567,-46.52664 -23.80648,-46.52764 -23.80657,-46.52896 -23.80731,-46.52847 -23.8063,-46.53091 -23.8066,-46.53101 -23.806,-46.53154 -23.80604,-46.53203 -23.80552,-46.53135 -23.80465,-46.53118 -23.80373,-46.53026 -23.80337,-46.53069 -23.80237,-46.52997 -23.8016,-46.52916 -23.80194,-46.5291 -23.80126,-46.52844 -23.80102,-46.52597 -23.79766,-46.52744 -23.79862,-46.5285 -23.79837,-46.52854 -23.79913,-46.52915 -23.79974,-46.53053 -23.79987,-46.53176 -23.79668,-46.52972 -23.79719,-46.52871 -23.79608,-46.52871 -23.7951,-46.53015 -23.79358,-46.53126 -23.79298)),((-46.51615 -23.77842,-46.51822 -23.77817,-46.52047 -23.77734,-46.52255 -23.77722,-46.52356 -23.77453,-46.52342 -23.77389,-46.52298 -23.77377,-46.5215 -23.77416,-46.52212 -23.77212,-46.52127 -23.77046,-46.51931 -23.7695,-46.51668 -23.76887,-46.51476 -23.77211,-46.51176 -23.77377,-46.51132 -23.77414,-46.5112 -23.77297,-46.51057 -23.77282,-46.51027 -23.77411,-46.5058 -23.77812,-46.50259 -23.78185,-46.50277 -23.78219,-46.50352 -23.78248,-46.50486 -23.78101,-46.50623 -23.78099,-46.50671 -23.77997,-46.50851 -23.77918,-46.51615 -23.77842)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rio-grande'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rio Pequeno', 'rio-pequeno', 'sp-sao-bernardo-do-campo-rio-pequeno', true, 26)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53734 -23.87928,-46.5369 -23.87815,-46.53719 -23.87716,-46.53827 -23.87689,-46.53847 -23.87773,-46.539 -23.87774,-46.53866 -23.87684,-46.53975 -23.87662,-46.53946 -23.876,-46.54014 -23.87559,-46.54099 -23.876,-46.54133 -23.87725,-46.54176 -23.87679,-46.54277 -23.87718,-46.54244 -23.87473,-46.54283 -23.8751,-46.54343 -23.87503,-46.5442 -23.87384,-46.54297 -23.87331,-46.54491 -23.87335,-46.54553 -23.87212,-46.54604 -23.87253,-46.54711 -23.87179,-46.54651 -23.87125,-46.54409 -23.87127,-46.54411 -23.87219,-46.54343 -23.87248,-46.54324 -23.87113,-46.54235 -23.87104,-46.54188 -23.87139,-46.54196 -23.87224,-46.54002 -23.87203,-46.53661 -23.87314,-46.53656 -23.87237,-46.5376 -23.87217,-46.53849 -23.87029,-46.53878 -23.87016,-46.53895 -23.87079,-46.53936 -23.87081,-46.53963 -23.87026,-46.53931 -23.87004,-46.54084 -23.87024,-46.54101 -23.86963,-46.54038 -23.86956,-46.53998 -23.86905,-46.54073 -23.86822,-46.5429 -23.86891,-46.54297 -23.86977,-46.54389 -23.86966,-46.54476 -23.86856,-46.54501 -23.86966,-46.54576 -23.87014,-46.54646 -23.86927,-46.54685 -23.87002,-46.54859 -23.86995,-46.54816 -23.86934,-46.54625 -23.86895,-46.54639 -23.86859,-46.5477 -23.86832,-46.54912 -23.86902,-46.54886 -23.86796,-46.54695 -23.8677,-46.54632 -23.86718,-46.54731 -23.86665,-46.54779 -23.86561,-46.54806 -23.86682,-46.54905 -23.86682,-46.54958 -23.86532,-46.5512 -23.86435,-46.55144 -23.86465,-46.55007 -23.86598,-46.54983 -23.86721,-46.55106 -23.86711,-46.55118 -23.86617,-46.55178 -23.86644,-46.55208 -23.86573,-46.55285 -23.86542,-46.55307 -23.86499,-46.55278 -23.86421,-46.55155 -23.86455,-46.55135 -23.86428,-46.55213 -23.8632,-46.55159 -23.85998,-46.55111 -23.8594,-46.55081 -23.85964,-46.55114 -23.86169,-46.55044 -23.86085,-46.55004 -23.86117,-46.54944 -23.86409,-46.54898 -23.86425,-46.5484 -23.86345,-46.54503 -23.86435,-46.54486 -23.86387,-46.5483 -23.86204,-46.54841 -23.86164,-46.54787 -23.86119,-46.54866 -23.86115,-46.54985 -23.85825,-46.54769 -23.86062,-46.54627 -23.86055,-46.54574 -23.86087,-46.54585 -23.86036,-46.54787 -23.85947,-46.54866 -23.85835,-46.54854 -23.85782,-46.54731 -23.85775,-46.54481 -23.8585,-46.54489 -23.85809,-46.54794 -23.85688,-46.54828 -23.85625,-46.54729 -23.85572,-46.54636 -23.85581,-46.54637 -23.85366,-46.54584 -23.85266,-46.54497 -23.8537,-46.54514 -23.85622,-46.54448 -23.85685,-46.54392 -23.8567,-46.54448 -23.85515,-46.54393 -23.85285,-46.54453 -23.85135,-46.54359 -23.85125,-46.54369 -23.84935,-46.54228 -23.84956,-46.54202 -23.85034,-46.54098 -23.85114,-46.54056 -23.85062,-46.53954 -23.8505,-46.53894 -23.85091,-46.53877 -23.85166,-46.53908 -23.85338,-46.53972 -23.8536,-46.54022 -23.85334,-46.54093 -23.85379,-46.54172 -23.85293,-46.54172 -23.85244,-46.54213 -23.85237,-46.54252 -23.85304,-46.54313 -23.85319,-46.54289 -23.85244,-46.54363 -23.8531,-46.54386 -23.85392,-46.54303 -23.85552,-46.54124 -23.85643,-46.54142 -23.85704,-46.54268 -23.85736,-46.54225 -23.85791,-46.54235 -23.85878,-46.54044 -23.85776,-46.5399 -23.85786,-46.53966 -23.85871,-46.54066 -23.8601,-46.54062 -23.86098,-46.53924 -23.85932,-46.53819 -23.8597,-46.53787 -23.86046,-46.53818 -23.86152,-46.53765 -23.86165,-46.53734 -23.86232,-46.53827 -23.86334,-46.53714 -23.86313,-46.53631 -23.86421,-46.53571 -23.86537,-46.53604 -23.86692,-46.5358 -23.86635,-46.53435 -23.86559,-46.53366 -23.86565,-46.53122 -23.8675,-46.53079 -23.86886,-46.53024 -23.86702,-46.5324 -23.86524,-46.53238 -23.86462,-46.53367 -23.86298,-46.5345 -23.86306,-46.53483 -23.86242,-46.53572 -23.86276,-46.53623 -23.86197,-46.53611 -23.86045,-46.53464 -23.85999,-46.53545 -23.8594,-46.53551 -23.85878,-46.53616 -23.85929,-46.53658 -23.85905,-46.53654 -23.85796,-46.53688 -23.8578,-46.53724 -23.85822,-46.5378 -23.85795,-46.53856 -23.85648,-46.53718 -23.85621,-46.53425 -23.85793,-46.53327 -23.85815,-46.53332 -23.85774,-46.53382 -23.85697,-46.53553 -23.85598,-46.53565 -23.85548,-46.53744 -23.855,-46.53798 -23.85521,-46.53833 -23.85457,-46.53931 -23.85465,-46.53826 -23.85327,-46.53802 -23.8515,-46.53742 -23.85097,-46.53695 -23.85169,-46.53737 -23.85206,-46.53643 -23.85315,-46.53611 -23.85305,-46.53611 -23.85142,-46.53531 -23.85128,-46.53482 -23.85167,-46.53447 -23.85278,-46.53461 -23.85419,-46.53344 -23.85445,-46.53349 -23.85246,-46.53318 -23.85205,-46.53243 -23.85215,-46.53202 -23.85256,-46.53214 -23.85295,-46.53156 -23.85295,-46.53146 -23.85356,-46.53091 -23.85363,-46.53096 -23.8543,-46.5294 -23.85598,-46.52832 -23.85517,-46.52868 -23.85423,-46.52776 -23.85382,-46.52786 -23.85346,-46.529 -23.85314,-46.52929 -23.85283,-46.52916 -23.85177,-46.52819 -23.85097,-46.5304 -23.85111,-46.53081 -23.85017,-46.52987 -23.84993,-46.52952 -23.84808,-46.52885 -23.84775,-46.53023 -23.84722,-46.53057 -23.84814,-46.53153 -23.84777,-46.53146 -23.84849,-46.53221 -23.84886,-46.53299 -23.84767,-46.53316 -23.84864,-46.53388 -23.84886,-46.53425 -23.84849,-46.53441 -23.84886,-46.53509 -23.84821,-46.53522 -23.84714,-46.53582 -23.84787,-46.53579 -23.84896,-46.53659 -23.84888,-46.53737 -23.84808,-46.53947 -23.84801,-46.54098 -23.84656,-46.54102 -23.84601,-46.54037 -23.84579,-46.53891 -23.84675,-46.53817 -23.84784,-46.53749 -23.84791,-46.53892 -23.84564,-46.53856 -23.84503,-46.53715 -23.84626,-46.53611 -23.84442,-46.53337 -23.84407,-46.53188 -23.84534,-46.53177 -23.84384,-46.53 -23.84434,-46.53038 -23.84287,-46.53107 -23.84295,-46.53245 -23.84229,-46.53337 -23.8429,-46.53461 -23.84263,-46.53493 -23.84108,-46.5353 -23.84109,-46.53586 -23.84017,-46.53676 -23.8418,-46.53682 -23.84308,-46.53874 -23.84352,-46.53893 -23.84302,-46.53967 -23.84293,-46.53989 -23.84242,-46.53787 -23.84264,-46.5377 -23.84245,-46.53867 -23.84135,-46.53749 -23.84078,-46.53659 -23.84079,-46.53546 -23.83886,-46.53632 -23.83889,-46.53635 -23.83946,-46.53704 -23.83994,-46.53847 -23.83973,-46.53874 -23.83998,-46.53684 -23.8376,-46.53843 -23.83791,-46.53954 -23.83714,-46.53744 -23.83593,-46.5364 -23.83724,-46.53528 -23.83787,-46.53507 -23.83693,-46.53597 -23.83642,-46.53663 -23.8346,-46.53467 -23.83317,-46.53363 -23.83353,-46.53367 -23.83424,-46.53292 -23.8342,-46.533 -23.83674,-46.532 -23.83593,-46.53125 -23.83297,-46.53014 -23.83389,-46.52944 -23.83524,-46.53024 -23.83566,-46.52964 -23.83624,-46.52973 -23.83682,-46.53184 -23.83745,-46.53211 -23.83871,-46.53046 -23.83815,-46.52961 -23.83965,-46.52736 -23.83585,-46.52641 -23.83224,-46.52684 -23.83103,-46.5279 -23.83023,-46.52707 -23.83006,-46.52763 -23.82942,-46.52762 -23.82858,-46.52826 -23.82897,-46.52882 -23.82855,-46.52926 -23.82909,-46.53 -23.82808,-46.53001 -23.82945,-46.53053 -23.82967,-46.53116 -23.82916,-46.53153 -23.82801,-46.53197 -23.82886,-46.5324 -23.82882,-46.53298 -23.82945,-46.53323 -23.82928,-46.53308 -23.82758,-46.53371 -23.82703,-46.53302 -23.8264,-46.53181 -23.8272,-46.53116 -23.82686,-46.53171 -23.82662,-46.53181 -23.82591,-46.53131 -23.82529,-46.53174 -23.82515,-46.53165 -23.82472,-46.53235 -23.82376,-46.53297 -23.82345,-46.53268 -23.82287,-46.53036 -23.82297,-46.52722 -23.82649,-46.52666 -23.82621,-46.5268 -23.82551,-46.52743 -23.82495,-46.52777 -23.8234,-46.5259 -23.82305,-46.52751 -23.82155,-46.52912 -23.82161,-46.52944 -23.82106,-46.5304 -23.82136,-46.53212 -23.82114,-46.53232 -23.81989,-46.53285 -23.81989,-46.533 -23.82051,-46.53357 -23.8201,-46.53389 -23.81952,-46.53343 -23.81867,-46.53246 -23.81916,-46.53062 -23.8193,-46.53214 -23.81824,-46.53135 -23.81715,-46.53254 -23.81703,-46.5335 -23.81596,-46.53215 -23.815,-46.53064 -23.81713,-46.529 -23.81809,-46.52834 -23.81918,-46.52837 -23.82047,-46.52803 -23.82087,-46.52528 -23.82097,-46.52431 -23.82119,-46.52408 -23.82161,-46.52379 -23.82148,-46.52348 -23.81819,-46.52419 -23.81775,-46.52436 -23.81698,-46.52387 -23.8164,-46.52242 -23.81611,-46.52358 -23.81546,-46.52433 -23.81551,-46.52433 -23.81444,-46.52254 -23.81398,-46.52208 -23.81308,-46.5244 -23.81326,-46.5246 -23.8127,-46.52578 -23.81246,-46.52667 -23.81308,-46.52706 -23.81277,-46.52684 -23.81211,-46.52857 -23.8118,-46.52968 -23.81073,-46.52726 -23.80992,-46.52402 -23.81158,-46.52331 -23.81146,-46.52385 -23.81069,-46.52371 -23.80976,-46.52218 -23.80988,-46.52056 -23.80923,-46.52004 -23.80979,-46.52004 -23.81059,-46.51921 -23.81028,-46.51898 -23.81128,-46.51792 -23.81183,-46.51699 -23.81148,-46.51728 -23.81044,-46.51813 -23.8102,-46.51826 -23.80852,-46.51589 -23.80751,-46.51539 -23.80812,-46.51563 -23.80906,-46.51449 -23.81008,-46.51411 -23.81005,-46.51389 -23.80914,-46.5144 -23.80868,-46.51415 -23.80792,-46.5131 -23.80776,-46.512 -23.80884,-46.51238 -23.80942,-46.51283 -23.80943,-46.51297 -23.8101,-46.51219 -23.81003,-46.51165 -23.81107,-46.51079 -23.81012,-46.51036 -23.8112,-46.50927 -23.81061,-46.50909 -23.80964,-46.50981 -23.80889,-46.50925 -23.80834,-46.50959 -23.80757,-46.50909 -23.80715,-46.50815 -23.81204,-46.51156 -23.82336,-46.50004 -23.8335,-46.50551 -23.83923,-46.50437 -23.85122,-46.5067 -23.85277,-46.53611 -23.88104,-46.53658 -23.88052,-46.53622 -23.87965,-46.53743 -23.88019,-46.53734 -23.87928)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rio-pequeno'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Rudge Ramos', 'rudge-ramos', 'sp-sao-bernardo-do-campo-rudge-ramos', true, 27)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56027 -23.65698,-46.55351 -23.66658,-46.5531 -23.66762,-46.55316 -23.66909,-46.56774 -23.67144,-46.56891 -23.67304,-46.56928 -23.6753,-46.56961 -23.67556,-46.57671 -23.65773,-46.58349 -23.6456,-46.58466 -23.64441,-46.58433 -23.64374,-46.58338 -23.64104,-46.58052 -23.64338,-46.57408 -23.65034,-46.57273 -23.65047,-46.57086 -23.64924,-46.56504 -23.65082,-46.56365 -23.6522,-46.5629 -23.6538,-46.56128 -23.65517,-46.56027 -23.65698)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'rudge-ramos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Santa Cruz', 'santa-cruz', 'sp-sao-bernardo-do-campo-santa-cruz', true, 28)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60243 -23.8435,-46.60194 -23.84254,-46.60123 -23.84219,-46.59803 -23.8427,-46.59143 -23.83969,-46.59125 -23.84,-46.59177 -23.84096,-46.59332 -23.84246,-46.59735 -23.8447,-46.59824 -23.84483,-46.59948 -23.84414,-46.60031 -23.84414,-46.60212 -23.84504,-46.60326 -23.84445,-46.60291 -23.84351,-46.60243 -23.8435)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'santa-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Santa Terezinha', 'santa-terezinha', 'sp-sao-bernardo-do-campo-santa-terezinha', true, 29)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.53531 -23.72391,-46.53813 -23.72181,-46.53881 -23.72182,-46.5391 -23.721,-46.54095 -23.72036,-46.54129 -23.718,-46.54207 -23.71648,-46.54194 -23.71459,-46.54437 -23.71083,-46.54221 -23.70935,-46.54133 -23.71045,-46.53618 -23.71374,-46.53637 -23.71397,-46.53451 -23.71546,-46.53401 -23.71524,-46.53304 -23.71526,-46.53371 -23.7159,-46.53283 -23.71643,-46.53244 -23.71778,-46.53087 -23.71825,-46.5289 -23.7196,-46.52643 -23.72242,-46.52776 -23.72395,-46.52954 -23.72399,-46.53286 -23.72585,-46.53531 -23.72391)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'santa-terezinha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Taboão', 'taboao', 'sp-sao-bernardo-do-campo-taboao', true, 30)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60238 -23.65466,-46.5992 -23.65302,-46.59648 -23.65282,-46.59545 -23.65162,-46.59092 -23.64951,-46.58469 -23.64527,-46.58466 -23.64441,-46.58349 -23.6456,-46.57671 -23.65773,-46.58243 -23.65801,-46.58467 -23.65465,-46.5882 -23.65919,-46.58953 -23.65946,-46.59096 -23.66097,-46.59284 -23.66216,-46.59603 -23.66346,-46.59894 -23.66319,-46.59983 -23.66258,-46.60123 -23.66271,-46.60181 -23.66285,-46.60487 -23.66554,-46.60585 -23.6674,-46.60909 -23.66951,-46.61304 -23.66642,-46.6133 -23.66566,-46.61307 -23.66345,-46.61482 -23.66224,-46.61641 -23.65909,-46.61634 -23.65797,-46.61536 -23.65893,-46.61489 -23.66,-46.61413 -23.66022,-46.61015 -23.6586,-46.60682 -23.65629,-46.60344 -23.65595,-46.60238 -23.65466)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'taboao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Taquacetuba', 'taquacetuba', 'sp-sao-bernardo-do-campo-taquacetuba', true, 31)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.60827 -23.82959,-46.60901 -23.82795,-46.61102 -23.82606,-46.61162 -23.8246,-46.61146 -23.82351,-46.61018 -23.82275,-46.61084 -23.82254,-46.61195 -23.82297,-46.61347 -23.82179,-46.61438 -23.82173,-46.61465 -23.82121,-46.6141 -23.82016,-46.61515 -23.82019,-46.61579 -23.81908,-46.61529 -23.81837,-46.61112 -23.81841,-46.61197 -23.81787,-46.61155 -23.81714,-46.61284 -23.81732,-46.61471 -23.81648,-46.61525 -23.81428,-46.615 -23.81272,-46.6154 -23.81176,-46.61703 -23.81051,-46.61817 -23.80873,-46.61959 -23.80863,-46.62074 -23.80825,-46.62102 -23.8078,-46.62049 -23.80714,-46.62072 -23.8066,-46.61988 -23.80561,-46.61787 -23.80517,-46.61854 -23.80493,-46.61883 -23.80438,-46.61883 -23.80245,-46.61746 -23.80209,-46.61898 -23.80147,-46.61871 -23.80088,-46.61947 -23.80053,-46.61905 -23.79787,-46.61688 -23.79836,-46.61466 -23.80012,-46.61414 -23.80107,-46.61209 -23.80116,-46.61107 -23.80166,-46.61073 -23.80244,-46.61175 -23.80479,-46.61163 -23.80516,-46.6098 -23.80607,-46.60939 -23.80692,-46.60899 -23.80681,-46.60845 -23.8046,-46.60761 -23.80375,-46.60596 -23.80386,-46.60602 -23.80514,-46.6056 -23.80511,-46.60456 -23.80358,-46.60389 -23.80323,-46.60166 -23.80323,-46.60084 -23.80374,-46.60063 -23.8056,-46.60164 -23.80608,-46.60081 -23.80665,-46.6008 -23.80708,-46.60136 -23.80743,-46.60203 -23.80729,-46.60287 -23.80637,-46.60312 -23.80733,-46.60266 -23.80775,-46.60278 -23.80811,-46.6003 -23.80854,-46.60028 -23.80944,-46.60205 -23.81,-46.60354 -23.80906,-46.60372 -23.80953,-46.60324 -23.80987,-46.60298 -23.81047,-46.60337 -23.81112,-46.60201 -23.81081,-46.60253 -23.81184,-46.60235 -23.81218,-46.60121 -23.81091,-46.60044 -23.81095,-46.60021 -23.81143,-46.59895 -23.81058,-46.59858 -23.81101,-46.59857 -23.81219,-46.59958 -23.81276,-46.59851 -23.81327,-46.59941 -23.81443,-46.60075 -23.81447,-46.60125 -23.8158,-46.60353 -23.81602,-46.60209 -23.81647,-46.6023 -23.81725,-46.6017 -23.81737,-46.60101 -23.81651,-46.59941 -23.81573,-46.59795 -23.81598,-46.5976 -23.81809,-46.59803 -23.81954,-46.59947 -23.82067,-46.59958 -23.82115,-46.59688 -23.82039,-46.59557 -23.8215,-46.59547 -23.82215,-46.59558 -23.82336,-46.59741 -23.82541,-46.59687 -23.82552,-46.5949 -23.82435,-46.59364 -23.82485,-46.59337 -23.82522,-46.59392 -23.82663,-46.59283 -23.82613,-46.59187 -23.82697,-46.59132 -23.82835,-46.59197 -23.82869,-46.59114 -23.82942,-46.59154 -23.83086,-46.59273 -23.83103,-46.59316 -23.83144,-46.59228 -23.83172,-46.59244 -23.83238,-46.59308 -23.8331,-46.59546 -23.83411,-46.5956 -23.83447,-46.59364 -23.83419,-46.59071 -23.83278,-46.5898 -23.83399,-46.58973 -23.83696,-46.58917 -23.83871,-46.58805 -23.83876,-46.58733 -23.83745,-46.58677 -23.83803,-46.5877 -23.83915,-46.58977 -23.83911,-46.59803 -23.8427,-46.60123 -23.84219,-46.60194 -23.84254,-46.60243 -23.8435,-46.60291 -23.84351,-46.60326 -23.84445,-46.60526 -23.84411,-46.60568 -23.84258,-46.60718 -23.84204,-46.60781 -23.83954,-46.60848 -23.83851,-46.60816 -23.83601,-46.60887 -23.8342,-46.60851 -23.83219,-46.60798 -23.83132,-46.60827 -23.82959)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'taquacetuba'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Tatetos', 'tatetos', 'sp-sao-bernardo-do-campo-tatetos', true, 32)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55725 -23.81648,-46.5572 -23.81725,-46.5577 -23.81753,-46.55848 -23.81907,-46.55848 -23.82003,-46.55964 -23.82059,-46.55972 -23.82172,-46.56059 -23.82226,-46.56109 -23.82208,-46.56171 -23.82294,-46.56267 -23.82268,-46.56421 -23.82326,-46.56618 -23.82342,-46.56613 -23.82413,-46.5648 -23.82449,-46.56373 -23.82431,-46.56278 -23.82464,-46.5622 -23.82417,-46.56039 -23.82413,-46.56008 -23.82654,-46.55936 -23.82824,-46.55938 -23.82954,-46.5598 -23.83023,-46.56338 -23.83276,-46.56477 -23.83524,-46.56591 -23.83631,-46.56775 -23.83622,-46.56955 -23.83535,-46.57075 -23.83529,-46.57423 -23.83704,-46.57556 -23.83679,-46.57703 -23.83787,-46.57946 -23.83856,-46.58039 -23.83919,-46.58367 -23.83792,-46.58468 -23.83829,-46.58566 -23.83748,-46.58677 -23.83803,-46.58707 -23.8374,-46.58614 -23.8364,-46.58658 -23.83611,-46.58722 -23.83423,-46.58693 -23.83301,-46.58786 -23.83228,-46.58837 -23.83117,-46.5884 -23.83069,-46.58795 -23.83044,-46.58888 -23.83005,-46.58879 -23.82905,-46.58964 -23.82794,-46.58934 -23.82674,-46.58899 -23.82633,-46.58652 -23.82639,-46.5839 -23.82801,-46.58189 -23.82982,-46.58079 -23.8298,-46.58077 -23.82952,-46.58105 -23.82881,-46.5856 -23.82565,-46.5857 -23.82364,-46.58688 -23.82443,-46.58788 -23.82459,-46.59041 -23.82335,-46.5906 -23.82268,-46.58823 -23.8211,-46.59168 -23.82184,-46.59084 -23.82069,-46.59112 -23.82035,-46.59168 -23.82049,-46.59172 -23.81953,-46.58959 -23.81884,-46.58952 -23.81831,-46.59162 -23.81837,-46.59206 -23.81812,-46.59187 -23.81748,-46.59249 -23.8173,-46.59224 -23.81701,-46.59329 -23.81645,-46.5931 -23.81499,-46.59346 -23.81431,-46.59286 -23.81343,-46.59322 -23.81204,-46.59298 -23.81114,-46.59228 -23.81044,-46.59019 -23.81076,-46.58995 -23.8115,-46.58905 -23.81228,-46.58889 -23.81196,-46.58845 -23.81299,-46.58811 -23.81268,-46.58622 -23.81313,-46.58646 -23.81202,-46.58759 -23.81092,-46.58781 -23.81014,-46.58861 -23.8102,-46.58937 -23.8097,-46.58959 -23.80827,-46.59104 -23.80845,-46.59244 -23.80795,-46.59258 -23.80745,-46.5922 -23.80695,-46.59073 -23.80587,-46.59083 -23.80509,-46.59136 -23.80479,-46.59332 -23.80603,-46.59426 -23.80585,-46.59529 -23.80479,-46.59545 -23.80424,-46.59478 -23.80346,-46.59502 -23.8027,-46.59543 -23.80324,-46.59605 -23.8023,-46.59507 -23.8012,-46.59649 -23.80118,-46.59675 -23.80058,-46.59599 -23.80035,-46.59729 -23.80023,-46.59753 -23.79891,-46.59653 -23.79797,-46.59509 -23.79805,-46.59378 -23.79743,-46.59368 -23.79703,-46.59701 -23.79021,-46.59826 -23.78914,-46.59791 -23.78867,-46.59648 -23.78818,-46.59621 -23.78874,-46.59447 -23.78947,-46.5954 -23.78927,-46.59555 -23.78957,-46.59225 -23.79623,-46.59103 -23.79751,-46.59068 -23.79539,-46.58944 -23.79487,-46.58756 -23.7949,-46.58602 -23.79542,-46.58503 -23.79666,-46.58446 -23.79821,-46.58323 -23.7986,-46.58429 -23.79567,-46.58419 -23.79397,-46.58303 -23.79299,-46.58086 -23.79277,-46.58033 -23.7918,-46.57916 -23.79151,-46.57884 -23.79159,-46.57843 -23.79315,-46.57968 -23.79487,-46.57849 -23.79627,-46.57779 -23.79938,-46.57736 -23.79923,-46.57762 -23.79771,-46.57713 -23.79672,-46.57544 -23.79695,-46.57429 -23.79799,-46.57346 -23.79703,-46.5716 -23.79692,-46.57038 -23.79804,-46.57131 -23.8002,-46.56905 -23.80035,-46.56833 -23.80268,-46.56717 -23.80345,-46.56605 -23.80499,-46.56499 -23.80456,-46.56321 -23.8051,-46.56115 -23.8041,-46.55956 -23.80439,-46.55931 -23.80459,-46.55968 -23.80507,-46.56087 -23.80518,-46.56025 -23.80608,-46.56193 -23.8067,-46.56247 -23.80688,-46.56446 -23.8062,-46.56329 -23.8078,-46.56347 -23.8082,-46.5657 -23.81031,-46.56666 -23.81019,-46.5666 -23.81095,-46.56816 -23.81263,-46.56929 -23.81318,-46.56931 -23.81394,-46.56895 -23.8153,-46.5658 -23.81199,-46.56508 -23.81189,-46.56462 -23.81193,-46.56387 -23.81326,-46.56381 -23.81065,-46.56283 -23.81013,-46.56263 -23.80889,-46.56187 -23.80864,-46.56181 -23.80806,-46.56069 -23.80728,-46.55966 -23.80738,-46.55946 -23.80899,-46.5585 -23.807,-46.55866 -23.806,-46.55818 -23.8059,-46.55788 -23.80608,-46.55828 -23.80752,-46.55772 -23.80933,-46.55796 -23.81009,-46.55906 -23.81095,-46.557 -23.81013,-46.55678 -23.80883,-46.55714 -23.80702,-46.5567 -23.80668,-46.55593 -23.80728,-46.55648 -23.80915,-46.55481 -23.81045,-46.55511 -23.81111,-46.55491 -23.81201,-46.55561 -23.81247,-46.55618 -23.81215,-46.55654 -23.81334,-46.5589 -23.81277,-46.5567 -23.8144,-46.55664 -23.8149,-46.55866 -23.81466,-46.55902 -23.81584,-46.56033 -23.81634,-46.55984 -23.81684,-46.56033 -23.81781,-46.56171 -23.81853,-46.56075 -23.81869,-46.55992 -23.81837,-46.55836 -23.81648,-46.55725 -23.81648)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'tatetos'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Varginha', 'varginha', 'sp-sao-bernardo-do-campo-varginha', true, 33)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50829 -23.7758,-46.51027 -23.77411,-46.51057 -23.77282,-46.50964 -23.77307,-46.50926 -23.77359,-46.50874 -23.77279,-46.50761 -23.77212,-46.5066 -23.77192,-46.50512 -23.7725,-46.50509 -23.77129,-46.50455 -23.77033,-46.50416 -23.76994,-46.50144 -23.76955,-46.50091 -23.76798,-46.50049 -23.76771,-46.49889 -23.76773,-46.4978 -23.76841,-46.49742 -23.76936,-46.49527 -23.77097,-46.49447 -23.77331,-46.49413 -23.77273,-46.49464 -23.77038,-46.49536 -23.77001,-46.49532 -23.76915,-46.49603 -23.76769,-46.49566 -23.76692,-46.4928 -23.76392,-46.49106 -23.76317,-46.48951 -23.76309,-46.48753 -23.76382,-46.48548 -23.76545,-46.48512 -23.76762,-46.48545 -23.76795,-46.48658 -23.76787,-46.48805 -23.76931,-46.48577 -23.76867,-46.48478 -23.76927,-46.48469 -23.77162,-46.48516 -23.77255,-46.48487 -23.77337,-46.48547 -23.77425,-46.48346 -23.77611,-46.48312 -23.77587,-46.48346 -23.77456,-46.48315 -23.77173,-46.48339 -23.77095,-46.48261 -23.76981,-46.48333 -23.76942,-46.48314 -23.76727,-46.4837 -23.76657,-46.48368 -23.76561,-46.48355 -23.76512,-46.48292 -23.76497,-46.48199 -23.76521,-46.48079 -23.76628,-46.47922 -23.766,-46.47785 -23.76668,-46.47744 -23.7681,-46.47645 -23.76886,-46.47544 -23.77171,-46.4748 -23.77162,-46.4739 -23.77298,-46.47114 -23.77397,-46.46998 -23.77541,-46.46886 -23.77598,-46.46808 -23.77735,-46.46559 -23.77816,-46.46474 -23.77879,-46.46404 -23.78125,-46.46197 -23.78253,-46.46029 -23.78476,-46.45872 -23.78419,-46.457 -23.78483,-46.45718 -23.78619,-46.45747 -23.78628,-46.45798 -23.78552,-46.45894 -23.78539,-46.45789 -23.78679,-46.45805 -23.78778,-46.45879 -23.7875,-46.45966 -23.78622,-46.45974 -23.78731,-46.45787 -23.78865,-46.45914 -23.78943,-46.45951 -23.789,-46.46043 -23.78912,-46.46199 -23.78814,-46.46213 -23.78753,-46.46132 -23.78702,-46.46203 -23.78679,-46.46168 -23.78615,-46.46272 -23.78577,-46.46319 -23.78442,-46.46375 -23.78436,-46.46506 -23.7829,-46.46276 -23.78713,-46.46334 -23.78802,-46.46374 -23.78806,-46.46483 -23.78629,-46.46597 -23.78583,-46.46733 -23.78364,-46.46752 -23.78438,-46.465 -23.787,-46.46503 -23.78741,-46.46594 -23.78791,-46.46427 -23.78827,-46.46437 -23.7889,-46.46505 -23.78942,-46.46566 -23.78937,-46.4655 -23.79001,-46.46356 -23.78874,-46.46226 -23.78951,-46.46297 -23.79047,-46.46412 -23.79026,-46.46354 -23.79139,-46.46537 -23.79077,-46.46518 -23.79345,-46.46576 -23.79356,-46.46668 -23.79186,-46.46676 -23.79341,-46.46713 -23.79325,-46.46738 -23.79419,-46.46806 -23.79447,-46.46898 -23.79322,-46.46974 -23.79327,-46.46966 -23.79294,-46.47029 -23.79362,-46.47083 -23.79315,-46.47107 -23.7937,-46.47194 -23.79364,-46.47165 -23.79309,-46.47003 -23.79213,-46.46875 -23.79265,-46.46827 -23.79213,-46.46903 -23.79199,-46.46945 -23.79145,-46.46914 -23.79048,-46.46806 -23.78995,-46.46916 -23.78945,-46.47006 -23.79103,-46.47069 -23.79111,-46.47128 -23.7878,-46.47108 -23.78993,-46.4715 -23.79079,-46.47228 -23.79064,-46.47298 -23.78918,-46.47338 -23.78925,-46.47213 -23.79146,-46.47259 -23.79218,-46.47337 -23.79228,-46.47453 -23.79093,-46.47392 -23.79276,-46.47474 -23.79276,-46.47478 -23.7938,-46.47575 -23.79335,-46.4758 -23.79254,-46.47711 -23.79225,-46.47709 -23.79152,-46.47597 -23.7906,-46.4766 -23.79043,-46.47772 -23.79082,-46.47777 -23.78927,-46.47728 -23.78861,-46.47786 -23.78808,-46.4773 -23.78671,-46.47567 -23.78609,-46.47686 -23.78597,-46.47661 -23.78343,-46.47746 -23.78296,-46.47721 -23.78399,-46.47823 -23.78571,-46.47855 -23.78728,-46.47952 -23.78706,-46.48103 -23.78498,-46.48119 -23.78602,-46.48065 -23.78725,-46.47926 -23.78817,-46.47894 -23.78994,-46.48021 -23.78891,-46.48017 -23.78997,-46.48072 -23.78992,-46.48189 -23.7887,-46.48318 -23.78842,-46.48412 -23.78712,-46.48391 -23.78892,-46.48086 -23.79056,-46.47886 -23.7911,-46.47856 -23.79256,-46.47927 -23.7923,-46.47928 -23.79187,-46.48009 -23.7912,-46.4804 -23.79225,-46.48111 -23.79232,-46.48139 -23.7918,-46.48129 -23.79247,-46.48193 -23.79248,-46.4804 -23.79296,-46.48036 -23.79336,-46.48091 -23.79352,-46.4809 -23.79441,-46.4813 -23.79464,-46.48161 -23.79398,-46.48196 -23.79417,-46.48271 -23.79345,-46.48199 -23.79485,-46.48212 -23.79553,-46.48274 -23.79526,-46.48284 -23.79578,-46.48348 -23.7957,-46.48327 -23.79488,-46.48419 -23.79386,-46.48403 -23.79519,-46.48446 -23.79521,-46.48485 -23.79455,-46.48455 -23.79553,-46.48497 -23.7961,-46.48567 -23.7958,-46.48614 -23.79498,-46.48548 -23.79402,-46.4856 -23.79316,-46.48464 -23.79263,-46.48529 -23.79269,-46.48544 -23.79019,-46.48554 -23.79052,-46.4859 -23.79014,-46.48611 -23.79142,-46.48585 -23.7922,-46.48643 -23.79241,-46.4862 -23.79322,-46.48645 -23.79404,-46.48688 -23.79433,-46.48762 -23.79375,-46.48711 -23.79455,-46.48784 -23.79521,-46.48752 -23.79585,-46.48664 -23.79576,-46.48641 -23.7967,-46.48815 -23.79714,-46.48865 -23.79783,-46.48858 -23.79712,-46.4876 -23.7959,-46.48789 -23.79528,-46.48896 -23.79615,-46.48942 -23.796,-46.48912 -23.79329,-46.48956 -23.7923,-46.4883 -23.79013,-46.48818 -23.78828,-46.48873 -23.78844,-46.48881 -23.78937,-46.49043 -23.79112,-46.49187 -23.78929,-46.49269 -23.78978,-46.49412 -23.78867,-46.49332 -23.79052,-46.49153 -23.79188,-46.49135 -23.793,-46.49191 -23.79352,-46.49184 -23.79413,-46.49078 -23.79468,-46.49011 -23.79572,-46.49052 -23.79598,-46.49189 -23.79537,-46.49126 -23.79615,-46.49002 -23.79678,-46.48975 -23.79815,-46.49129 -23.79777,-46.49142 -23.79824,-46.49219 -23.7986,-46.49229 -23.79766,-46.49359 -23.79633,-46.49313 -23.79874,-46.49391 -23.79958,-46.49481 -23.79981,-46.49486 -23.79893,-46.4956 -23.79969,-46.49559 -23.79684,-46.49515 -23.79598,-46.49569 -23.79589,-46.49601 -23.79473,-46.49671 -23.7946,-46.49633 -23.79917,-46.49692 -23.80098,-46.49633 -23.80164,-46.49633 -23.80106,-46.49589 -23.80111,-46.49631 -23.80166,-46.49602 -23.80199,-46.49702 -23.80246,-46.49738 -23.80208,-46.49703 -23.80173,-46.49742 -23.80063,-46.498 -23.80191,-46.499 -23.8017,-46.4992 -23.80007,-46.49886 -23.79953,-46.49935 -23.79903,-46.49892 -23.79768,-46.49977 -23.79818,-46.49985 -23.79632,-46.50053 -23.79516,-46.50107 -23.79527,-46.50172 -23.79699,-46.50099 -23.79814,-46.50174 -23.79851,-46.50101 -23.79891,-46.50076 -23.79953,-46.50169 -23.79954,-46.50134 -23.80046,-46.50067 -23.80062,-46.50011 -23.80132,-46.50015 -23.8023,-46.50069 -23.80279,-46.5024 -23.80242,-46.50279 -23.80033,-46.50316 -23.80201,-46.50414 -23.80149,-46.50381 -23.80087,-46.50402 -23.8002,-46.50475 -23.79974,-46.50495 -23.79789,-46.50552 -23.79749,-46.50601 -23.79547,-46.50652 -23.79634,-46.50612 -23.7969,-46.50602 -23.79906,-46.50661 -23.79915,-46.50566 -23.7998,-46.50599 -23.80037,-46.50563 -23.80091,-46.50611 -23.80106,-46.50576 -23.80117,-46.50574 -23.80167,-46.50654 -23.80176,-46.50712 -23.80063,-46.50722 -23.80255,-46.50832 -23.80261,-46.50856 -23.80217,-46.50935 -23.80252,-46.50992 -23.80452,-46.51093 -23.79769,-46.51175 -23.79603,-46.52355 -23.78569,-46.51866 -23.7809,-46.51839 -23.78192,-46.51987 -23.78351,-46.51857 -23.78331,-46.51742 -23.78366,-46.51674 -23.78445,-46.51638 -23.78605,-46.5158 -23.78636,-46.51573 -23.7836,-46.51652 -23.78288,-46.51708 -23.78146,-46.51638 -23.78052,-46.5146 -23.78065,-46.51407 -23.78027,-46.51241 -23.78016,-46.51009 -23.78233,-46.5111 -23.77985,-46.5096 -23.77923,-46.51469 -23.77875,-46.51441 -23.77856,-46.50851 -23.77918,-46.50671 -23.77997,-46.50623 -23.78099,-46.50486 -23.78101,-46.50352 -23.78248,-46.50277 -23.78219,-46.50259 -23.78185,-46.5058 -23.77812,-46.50829 -23.7758)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'varginha'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Bernardo do Campo', 'sao-bernardo-do-campo', 'Zanzala', 'zanzala', 'sp-sao-bernardo-do-campo-zanzala', true, 34)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-bernardo-do-campo', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.50815 -23.81204,-46.50898 -23.807,-46.50813 -23.80752,-46.5078 -23.80934,-46.50732 -23.80802,-46.50675 -23.80779,-46.50647 -23.80825,-46.50677 -23.80969,-46.50612 -23.81012,-46.50518 -23.8086,-46.50505 -23.80752,-46.50468 -23.80747,-46.50374 -23.80857,-46.50337 -23.80808,-46.50374 -23.80744,-46.5037 -23.8064,-46.503 -23.80672,-46.50287 -23.80582,-46.5018 -23.80577,-46.50159 -23.80647,-46.50243 -23.80702,-46.50206 -23.80794,-46.50246 -23.80886,-46.50298 -23.80941,-46.50434 -23.80912,-46.50441 -23.81035,-46.50394 -23.8119,-46.50302 -23.81179,-46.50235 -23.81043,-46.50093 -23.81249,-46.5006 -23.81077,-46.50107 -23.81007,-46.50077 -23.80936,-46.50002 -23.81041,-46.49926 -23.81059,-46.49973 -23.81148,-46.49843 -23.81187,-46.49866 -23.81305,-46.49774 -23.81242,-46.49727 -23.81315,-46.49654 -23.81326,-46.49672 -23.81254,-46.49589 -23.81231,-46.49682 -23.81176,-46.49672 -23.81038,-46.49649 -23.81014,-46.49531 -23.81063,-46.49387 -23.81024,-46.49397 -23.81109,-46.49353 -23.8115,-46.49447 -23.81268,-46.49411 -23.81288,-46.49274 -23.81177,-46.4921 -23.81195,-46.49219 -23.81262,-46.49128 -23.81202,-46.49078 -23.81266,-46.49063 -23.81402,-46.48871 -23.81367,-46.48652 -23.81448,-46.4851 -23.81545,-46.48472 -23.8148,-46.48586 -23.81254,-46.48629 -23.81213,-46.48803 -23.81195,-46.48812 -23.81113,-46.48913 -23.81087,-46.48927 -23.81056,-46.48859 -23.80999,-46.48922 -23.80944,-46.49151 -23.80807,-46.49202 -23.808,-46.49223 -23.80867,-46.49346 -23.80859,-46.49343 -23.80808,-46.49243 -23.80739,-46.49248 -23.80677,-46.49282 -23.80661,-46.49293 -23.80695,-46.49405 -23.80622,-46.49379 -23.80723,-46.49424 -23.80755,-46.49497 -23.80703,-46.49563 -23.80721,-46.49589 -23.80846,-46.49667 -23.80765,-46.49618 -23.80718,-46.49719 -23.80668,-46.49774 -23.80748,-46.49758 -23.80658,-46.49793 -23.80559,-46.49704 -23.80496,-46.49685 -23.80575,-46.49564 -23.80714,-46.49499 -23.80699,-46.49549 -23.80551,-46.4932 -23.80592,-46.49289 -23.80517,-46.49417 -23.8041,-46.49406 -23.80348,-46.49225 -23.80499,-46.49191 -23.80382,-46.4912 -23.80503,-46.49055 -23.80505,-46.49076 -23.80321,-46.49015 -23.80227,-46.48937 -23.80351,-46.48946 -23.80449,-46.48863 -23.80475,-46.48725 -23.80709,-46.48686 -23.80698,-46.4868 -23.80466,-46.48573 -23.80382,-46.48589 -23.8033,-46.4868 -23.8034,-46.4878 -23.80274,-46.48746 -23.80159,-46.48788 -23.80136,-46.48783 -23.80096,-46.48689 -23.80092,-46.48644 -23.80241,-46.48535 -23.80289,-46.4851 -23.80213,-46.48522 -23.80118,-46.48574 -23.80071,-46.48553 -23.80023,-46.4847 -23.80083,-46.48501 -23.8015,-46.48405 -23.80272,-46.48432 -23.80324,-46.4837 -23.80362,-46.48374 -23.80445,-46.48229 -23.80534,-46.48183 -23.80368,-46.48113 -23.80372,-46.48035 -23.80292,-46.48145 -23.80263,-46.48161 -23.80182,-46.48234 -23.80161,-46.48187 -23.79993,-46.48079 -23.80102,-46.48007 -23.80249,-46.47886 -23.8012,-46.47949 -23.80084,-46.4794 -23.8,-46.48049 -23.79935,-46.48052 -23.7988,-46.47995 -23.79847,-46.4789 -23.79908,-46.47868 -23.79888,-46.47748 -23.80083,-46.47665 -23.8001,-46.47631 -23.80069,-46.47629 -23.80101,-46.47716 -23.80145,-46.47672 -23.8018,-46.47753 -23.80249,-46.47684 -23.80287,-46.4769 -23.80337,-46.47744 -23.80342,-46.47729 -23.80398,-46.47818 -23.80419,-46.47894 -23.80381,-46.47897 -23.80414,-46.47841 -23.80493,-46.47759 -23.80507,-46.47772 -23.8055,-46.47841 -23.80574,-46.47817 -23.80679,-46.4785 -23.80789,-46.47829 -23.80876,-46.4777 -23.80903,-46.47778 -23.80979,-46.47696 -23.81068,-46.47636 -23.81073,-46.47628 -23.8089,-46.47583 -23.80887,-46.47664 -23.80745,-46.47644 -23.80682,-46.47583 -23.80676,-46.47615 -23.80576,-46.47581 -23.80537,-46.47486 -23.80559,-46.47508 -23.80445,-46.47451 -23.80468,-46.47296 -23.80372,-46.47339 -23.80303,-46.47407 -23.80332,-46.47441 -23.80308,-46.47356 -23.80222,-46.47315 -23.8022,-46.47287 -23.80345,-46.4713 -23.80391,-46.47079 -23.80653,-46.47036 -23.80687,-46.46956 -23.80685,-46.46893 -23.80621,-46.46878 -23.80587,-46.46943 -23.80578,-46.46965 -23.80538,-46.46849 -23.8047,-46.46997 -23.80379,-46.47001 -23.8031,-46.46944 -23.80241,-46.46841 -23.803,-46.46736 -23.80298,-46.46639 -23.8038,-46.46678 -23.80492,-46.46534 -23.80486,-46.4652 -23.80524,-46.46591 -23.80578,-46.46587 -23.80619,-46.46366 -23.80673,-46.4634 -23.80708,-46.4637 -23.80903,-46.46301 -23.80946,-46.4638 -23.80973,-46.46453 -23.81192,-46.46392 -23.8125,-46.46205 -23.8112,-46.46043 -23.81101,-46.46029 -23.8104,-46.45953 -23.81028,-46.45927 -23.80981,-46.45986 -23.8093,-46.45966 -23.80873,-46.45743 -23.80847,-46.455 -23.80726,-46.45469 -23.80657,-46.45735 -23.80558,-46.45756 -23.80465,-46.45711 -23.80395,-46.45776 -23.80375,-46.45887 -23.80437,-46.459 -23.8048,-46.46031 -23.80441,-46.46059 -23.80495,-46.46144 -23.80399,-46.46077 -23.80388,-46.46107 -23.80311,-46.46194 -23.80324,-46.4628 -23.80256,-46.46288 -23.80319,-46.46339 -23.80293,-46.46339 -23.80263,-46.46168 -23.80206,-46.46348 -23.80161,-46.46351 -23.80115,-46.46226 -23.80034,-46.46257 -23.8,-46.46377 -23.79992,-46.46356 -23.79898,-46.46419 -23.799,-46.46359 -23.79811,-46.46189 -23.79767,-46.46158 -23.798,-46.46192 -23.79905,-46.46106 -23.80004,-46.46012 -23.80018,-46.45914 -23.79929,-46.4576 -23.80059,-46.45729 -23.79816,-46.45805 -23.7974,-46.45857 -23.79591,-46.45726 -23.79466,-46.45538 -23.7946,-46.45234 -23.79518,-46.45284 -23.79618,-46.45268 -23.79694,-46.45198 -23.79717,-46.45127 -23.79803,-46.45159 -23.79931,-46.45061 -23.79997,-46.45048 -23.80141,-46.44776 -23.80413,-46.4458 -23.8034,-46.44703 -23.80216,-46.44805 -23.79987,-46.44719 -23.79834,-46.44088 -23.80034,-46.43709 -23.80015,-46.43403 -23.80121,-46.43081 -23.80122,-46.43022 -23.80165,-46.4304 -23.80332,-46.44857 -23.80909,-46.48595 -23.83648,-46.48639 -23.83626,-46.4864 -23.83557,-46.48556 -23.83472,-46.48473 -23.83452,-46.48462 -23.83397,-46.48543 -23.8333,-46.48599 -23.83216,-46.48559 -23.831,-46.4858 -23.82985,-46.48705 -23.82934,-46.4858 -23.82861,-46.48654 -23.82827,-46.48763 -23.8286,-46.48795 -23.82829,-46.48758 -23.82741,-46.48564 -23.82646,-46.48285 -23.82809,-46.4835 -23.82701,-46.48333 -23.82668,-46.48122 -23.82566,-46.47906 -23.82584,-46.47573 -23.82697,-46.47596 -23.82625,-46.47892 -23.82439,-46.48137 -23.82487,-46.48212 -23.82433,-46.48224 -23.82531,-46.48471 -23.82541,-46.48529 -23.82488,-46.48547 -23.82238,-46.48629 -23.82476,-46.48772 -23.82414,-46.48787 -23.82341,-46.48775 -23.82504,-46.48709 -23.82556,-46.48941 -23.82612,-46.48955 -23.82817,-46.4907 -23.82746,-46.49116 -23.82654,-46.49172 -23.8271,-46.49222 -23.8267,-46.49274 -23.8268,-46.4932 -23.82576,-46.49364 -23.82578,-46.49383 -23.82714,-46.49495 -23.82724,-46.49511 -23.82821,-46.49559 -23.82839,-46.49585 -23.82789,-46.49665 -23.8282,-46.49725 -23.82978,-46.49678 -23.82942,-46.49611 -23.82974,-46.49375 -23.82772,-46.49322 -23.82827,-46.49359 -23.82944,-46.49231 -23.82871,-46.49197 -23.8292,-46.49038 -23.82936,-46.48868 -23.83133,-46.48893 -23.83213,-46.49221 -23.83286,-46.49357 -23.83373,-46.49441 -23.83357,-46.49452 -23.83438,-46.49534 -23.83458,-46.49517 -23.83603,-46.4965 -23.83614,-46.49638 -23.8366,-46.49695 -23.83759,-46.49637 -23.83781,-46.49618 -23.83729,-46.49488 -23.83679,-46.49464 -23.83627,-46.49406 -23.83639,-46.49355 -23.8358,-46.49327 -23.83592,-46.49326 -23.83532,-46.49279 -23.83552,-46.49176 -23.83503,-46.49139 -23.83612,-46.49107 -23.83603,-46.49126 -23.83649,-46.4909 -23.8375,-46.48994 -23.83817,-46.48926 -23.8381,-46.49094 -23.83951,-46.4896 -23.83948,-46.49438 -23.84228,-46.49679 -23.84508,-46.50437 -23.85122,-46.50551 -23.83923,-46.50004 -23.8335,-46.51156 -23.82336,-46.50815 -23.81204)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-bernardo-do-campo' AND n.slug = 'zanzala'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São Caetano do Sul (3548807) — 15 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-caetano-do-sul', 'São Caetano do Sul', '/maps/sp-sao-caetano-do-sul.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Barcelona', 'barcelona', 'sp-sao-caetano-do-sul-barcelona', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57198 -23.64802,-46.57204 -23.64859,-46.57165 -23.64871,-46.57185 -23.64967,-46.57254 -23.65034,-46.57354 -23.65053,-46.57457 -23.64999,-46.57678 -23.64731,-46.5765 -23.64687,-46.57209 -23.64625,-46.57198 -23.64802)),((-46.5528 -23.62509,-46.55561 -23.62697,-46.55798 -23.62104,-46.55121 -23.61666,-46.5484 -23.61897,-46.54517 -23.62469,-46.54797 -23.62693,-46.54934 -23.62971,-46.5528 -23.62509)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'barcelona'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Boa Vista', 'boa-vista', 'sp-sao-caetano-do-sul-boa-vista', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56025 -23.64392,-46.56156 -23.64302,-46.56255 -23.64114,-46.56395 -23.63953,-46.56481 -23.63939,-46.56461 -23.63661,-46.55692 -23.63646,-46.55687 -23.63913,-46.55489 -23.64294,-46.55496 -23.64557,-46.55531 -23.64824,-46.55606 -23.64884,-46.5569 -23.64803,-46.55785 -23.64581,-46.56025 -23.64392)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'boa-vista'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Centro', 'centro', 'sp-sao-caetano-do-sul-centro', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57413 -23.61619,-46.57672 -23.61614,-46.57659 -23.6152,-46.57763 -23.61519,-46.57755 -23.61317,-46.58063 -23.61201,-46.5793 -23.60471,-46.57639 -23.60764,-46.56945 -23.61026,-46.5695 -23.61323,-46.57067 -23.61291,-46.5713 -23.61501,-46.57244 -23.61501,-46.57247 -23.61629,-46.5732 -23.61592,-46.57327 -23.6162,-46.57413 -23.61619)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'centro'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Cerâmica', 'ceramica', 'sp-sao-caetano-do-sul-ceramica', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57602 -23.63018,-46.57895 -23.62851,-46.57826 -23.62967,-46.57844 -23.62993,-46.5801 -23.62896,-46.58139 -23.62879,-46.58164 -23.62805,-46.58277 -23.62694,-46.58305 -23.62566,-46.58239 -23.622,-46.58154 -23.622,-46.56941 -23.62202,-46.56929 -23.63252,-46.57342 -23.63101,-46.57379 -23.63052,-46.57432 -23.63123,-46.57602 -23.63018)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'ceramica'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Fundação', 'fundacao', 'sp-sao-caetano-do-sul-fundacao', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.571 -23.60971,-46.57639 -23.60764,-46.5793 -23.60467,-46.57945 -23.60216,-46.57882 -23.60085,-46.579 -23.59952,-46.57711 -23.6005,-46.57515 -23.60088,-46.57254 -23.60247,-46.558 -23.61182,-46.55649 -23.61201,-46.55603 -23.61388,-46.55817 -23.61411,-46.571 -23.60971)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'fundacao'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Jardim São Caetano', 'jardim-sao-caetano', 'sp-sao-caetano-do-sul-jardim-sao-caetano', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.58145 -23.64262,-46.58334 -23.64113,-46.58494 -23.63494,-46.58448 -23.63391,-46.58219 -23.63219,-46.57976 -23.63399,-46.57362 -23.63945,-46.57443 -23.64128,-46.57991 -23.6439,-46.58145 -23.64262)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'jardim-sao-caetano'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Mauá', 'maua', 'sp-sao-caetano-do-sul-maua', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57565 -23.64686,-46.5765 -23.64687,-46.57678 -23.64731,-46.58003 -23.64391,-46.57443 -23.64128,-46.57362 -23.63945,-46.56939 -23.63941,-46.56873 -23.63941,-46.56884 -23.64745,-46.56765 -23.64999,-46.57086 -23.64924,-46.57185 -23.64967,-46.57165 -23.64871,-46.57204 -23.64859,-46.57209 -23.64625,-46.57565 -23.64686)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'maua'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Nova Gerti', 'nova-gerti', 'sp-sao-caetano-do-sul-nova-gerti', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56156 -23.64302,-46.5606 -23.64372,-46.56181 -23.64562,-46.56473 -23.64674,-46.56721 -23.65016,-46.56771 -23.65003,-46.56884 -23.64745,-46.56873 -23.63941,-46.57362 -23.63945,-46.57401 -23.63883,-46.57332 -23.63881,-46.57156 -23.63676,-46.56859 -23.63669,-46.56796 -23.63626,-46.56722 -23.637,-46.56662 -23.63622,-46.56579 -23.63663,-46.56461 -23.63661,-46.56481 -23.63939,-46.56395 -23.63953,-46.56255 -23.64114,-46.56156 -23.64302)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'nova-gerti'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Olímpico', 'olimpico', 'sp-sao-caetano-do-sul-olimpico', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56108 -23.62195,-46.5576 -23.62192,-46.55561 -23.62697,-46.55656 -23.62785,-46.5567 -23.62938,-46.55492 -23.63233,-46.55495 -23.63285,-46.55692 -23.63646,-46.56308 -23.63662,-46.56461 -23.63661,-46.56424 -23.63471,-46.56476 -23.63315,-46.56382 -23.63315,-46.56375 -23.63083,-46.56305 -23.62936,-46.56403 -23.62898,-46.56408 -23.62197,-46.56108 -23.62195)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'olimpico'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Oswaldo Cruz', 'oswaldo-cruz', 'sp-sao-caetano-do-sul-oswaldo-cruz', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.56405 -23.62499,-46.56403 -23.62898,-46.56305 -23.62936,-46.56375 -23.63083,-46.56382 -23.63315,-46.56476 -23.63315,-46.56424 -23.63471,-46.56461 -23.63661,-46.56604 -23.63656,-46.56662 -23.63622,-46.56734 -23.637,-46.56796 -23.63626,-46.56859 -23.63669,-46.57156 -23.63676,-46.57074 -23.63424,-46.5711 -23.63422,-46.56998 -23.63227,-46.56929 -23.63252,-46.56941 -23.62202,-46.56408 -23.62197,-46.56405 -23.62499)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'oswaldo-cruz'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Prosperidade', 'prosperidade', 'sp-sao-caetano-do-sul-prosperidade', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55048 -23.60593,-46.54928 -23.60556,-46.54808 -23.60605,-46.54465 -23.61084,-46.54615 -23.61124,-46.54541 -23.61585,-46.54826 -23.61641,-46.55031 -23.61603,-46.55116 -23.61667,-46.55817 -23.61411,-46.55603 -23.61388,-46.55649 -23.61201,-46.55398 -23.61045,-46.55326 -23.60897,-46.55048 -23.60593)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'prosperidade'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santa Maria', 'santa-maria', 'sp-sao-caetano-do-sul-santa-maria', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.5517 -23.64023,-46.55194 -23.64169,-46.55168 -23.64253,-46.55477 -23.64417,-46.55506 -23.64249,-46.55699 -23.63867,-46.55672 -23.63584,-46.55501 -23.63326,-46.55492 -23.63233,-46.5567 -23.62938,-46.5567 -23.62817,-46.55621 -23.62738,-46.5528 -23.62509,-46.54934 -23.62971,-46.55066 -23.63778,-46.55157 -23.63892,-46.5517 -23.64023)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santa-maria'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santa Paula', 'santa-paula', 'sp-sao-caetano-do-sul-santa-paula', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.55597 -23.61486,-46.55121 -23.61666,-46.55798 -23.62104,-46.5576 -23.62192,-46.56215 -23.62196,-46.56941 -23.62202,-46.56945 -23.61026,-46.55597 -23.61486)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santa-paula'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'Santo Antônio', 'santo-antonio', 'sp-sao-caetano-do-sul-santo-antonio', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57327 -23.6162,-46.5732 -23.61592,-46.57247 -23.61629,-46.57244 -23.61501,-46.5713 -23.61501,-46.57067 -23.61291,-46.5695 -23.61323,-46.56941 -23.62202,-46.57778 -23.62203,-46.58239 -23.622,-46.58063 -23.61201,-46.57755 -23.61317,-46.57763 -23.61519,-46.57659 -23.6152,-46.57672 -23.61614,-46.57327 -23.6162)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'santo-antonio'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São Caetano do Sul', 'sao-caetano-do-sul', 'São José', 'sao-jose', 'sp-sao-caetano-do-sul-sao-jose', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-caetano-do-sul', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-46.57171 -23.63699,-46.57332 -23.63881,-46.57401 -23.63883,-46.58219 -23.63219,-46.58117 -23.62878,-46.5801 -23.62896,-46.57844 -23.62993,-46.57826 -23.62967,-46.57895 -23.62851,-46.57432 -23.63123,-46.57379 -23.63052,-46.57342 -23.63101,-46.56998 -23.63227,-46.5711 -23.63422,-46.57074 -23.63424,-46.57171 -23.63699)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-caetano-do-sul' AND n.slug = 'sao-jose'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São José do Rio Preto (3549805) — 10 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-jose-do-rio-preto', 'São José do Rio Preto', '/maps/sp-sao-jose-do-rio-preto.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Bosque', 'bosque', 'sp-sao-jose-do-rio-preto-bosque', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.36844 -20.78601,-49.36852 -20.7836,-49.3675 -20.77975,-49.37405 -20.77943,-49.37829 -20.78118,-49.38025 -20.78285,-49.38231 -20.78124,-49.3835 -20.77959,-49.38202 -20.77753,-49.37789 -20.7732,-49.37698 -20.76574,-49.37343 -20.75868,-49.37502 -20.75478,-49.37468 -20.75102,-49.37528 -20.74872,-49.38062 -20.74938,-49.3798 -20.7419,-49.38108 -20.72577,-49.38173 -20.72418,-49.38538 -20.71868,-49.38684 -20.70962,-49.38477 -20.7116,-49.38042 -20.71315,-49.37861 -20.71534,-49.37755 -20.71751,-49.37513 -20.71982,-49.37148 -20.72209,-49.36943 -20.72279,-49.36776 -20.72284,-49.36225 -20.71731,-49.36191 -20.71393,-49.35932 -20.70752,-49.35672 -20.70418,-49.35442 -20.70033,-49.35293 -20.69494,-49.35365 -20.69262,-49.35337 -20.69108,-49.35178 -20.68884,-49.34996 -20.68808,-49.34906 -20.68656,-49.3489 -20.68513,-49.34705 -20.68422,-49.34718 -20.68272,-49.3467 -20.68199,-49.34706 -20.67835,-49.34789 -20.67821,-49.34817 -20.67857,-49.34856 -20.67827,-49.34886 -20.6766,-49.34959 -20.67606,-49.35073 -20.67597,-49.35168 -20.67456,-49.35287 -20.67397,-49.35434 -20.67386,-49.35497 -20.67416,-49.35581 -20.67322,-49.35662 -20.6732,-49.35776 -20.67379,-49.36214 -20.67112,-49.36207 -20.67033,-49.36148 -20.66965,-49.36192 -20.66869,-49.36122 -20.66812,-49.35995 -20.66558,-49.35852 -20.66453,-49.3589 -20.66353,-49.35875 -20.66231,-49.35797 -20.66147,-49.35797 -20.66001,-49.35734 -20.65852,-49.35644 -20.65782,-49.35711 -20.65565,-49.35639 -20.65505,-49.35648 -20.65412,-49.35703 -20.65317,-49.35739 -20.65322,-49.3574 -20.65245,-49.35846 -20.65203,-49.35847 -20.64999,-49.35758 -20.64994,-49.35708 -20.64855,-49.35718 -20.64733,-49.35621 -20.6463,-49.35625 -20.64354,-49.35509 -20.64249,-49.35414 -20.64225,-49.35285 -20.64025,-49.35279 -20.63827,-49.35363 -20.63791,-49.35335 -20.63735,-49.35374 -20.63622,-49.35231 -20.63531,-49.35207 -20.63628,-49.35088 -20.6376,-49.34573 -20.64098,-49.34476 -20.6422,-49.34447 -20.64374,-49.34477 -20.64601,-49.3465 -20.64963,-49.34667 -20.65141,-49.34495 -20.65684,-49.34488 -20.65834,-49.34564 -20.66156,-49.34484 -20.66245,-49.34094 -20.66331,-49.3379 -20.74087,-49.33864 -20.74408,-49.35232 -20.7755,-49.35338 -20.78132,-49.36373 -20.79149,-49.36511 -20.78883,-49.36577 -20.78914,-49.36679 -20.78718,-49.36875 -20.78761,-49.36844 -20.78601)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'bosque'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Central', 'central', 'sp-sao-jose-do-rio-preto-central', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.38219 -20.82349,-49.39584 -20.82341,-49.40339 -20.8249,-49.4062 -20.82508,-49.4185 -20.82307,-49.41024 -20.81574,-49.41159 -20.81042,-49.40902 -20.80981,-49.40967 -20.80688,-49.40897 -20.80675,-49.40921 -20.8057,-49.4021 -20.80219,-49.39118 -20.79337,-49.38409 -20.78906,-49.38257 -20.78857,-49.38076 -20.78901,-49.3791 -20.78436,-49.38155 -20.78368,-49.38063 -20.78337,-49.37829 -20.78118,-49.37484 -20.77975,-49.37295 -20.77942,-49.3675 -20.77975,-49.36846 -20.7832,-49.36877 -20.78759,-49.36679 -20.78718,-49.36577 -20.78914,-49.36511 -20.78883,-49.36373 -20.79149,-49.35338 -20.78132,-49.35798 -20.82375,-49.35915 -20.82715,-49.36169 -20.83057,-49.36535 -20.82678,-49.36941 -20.82452,-49.37355 -20.82364,-49.38219 -20.82349)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'central'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'CEU', 'ceu', 'sp-sao-jose-do-rio-preto-ceu', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.39275 -20.76553,-49.39324 -20.76549,-49.39329 -20.76596,-49.39604 -20.76575,-49.3968 -20.7661,-49.39702 -20.76567,-49.39786 -20.76604,-49.39818 -20.76567,-49.39934 -20.76639,-49.40249 -20.76522,-49.40473 -20.76569,-49.4078 -20.76728,-49.40999 -20.76601,-49.41191 -20.7663,-49.41273 -20.7628,-49.41336 -20.763,-49.41377 -20.75979,-49.41547 -20.76049,-49.41631 -20.76037,-49.4178 -20.753,-49.42107 -20.74029,-49.42141 -20.74093,-49.42282 -20.74118,-49.42849 -20.72864,-49.42783 -20.72809,-49.42483 -20.73063,-49.42059 -20.73154,-49.41928 -20.73163,-49.4173 -20.73089,-49.41535 -20.72846,-49.4125 -20.72264,-49.41218 -20.72156,-49.41243 -20.71835,-49.41206 -20.71653,-49.41066 -20.7151,-49.40739 -20.71315,-49.4003 -20.70584,-49.39497 -20.70358,-49.39407 -20.7045,-49.39269 -20.70803,-49.39162 -20.70848,-49.38867 -20.70863,-49.38684 -20.70962,-49.38538 -20.71868,-49.38173 -20.72418,-49.38108 -20.72577,-49.3798 -20.7419,-49.38062 -20.74938,-49.37528 -20.74872,-49.37471 -20.75055,-49.37504 -20.75466,-49.37344 -20.7588,-49.37572 -20.76275,-49.37698 -20.76574,-49.37789 -20.7732,-49.38269 -20.77853,-49.38592 -20.7782,-49.385 -20.76967,-49.38543 -20.76744,-49.38862 -20.76669,-49.38875 -20.7677,-49.38787 -20.7686,-49.38848 -20.7689,-49.39023 -20.76848,-49.39303 -20.76772,-49.39275 -20.76553)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'ceu'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Cidade da Criança', 'cidade-da-crianca', 'sp-sao-jose-do-rio-preto-cidade-da-crianca', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.40921 -20.8057,-49.40897 -20.80675,-49.40967 -20.80688,-49.40902 -20.80981,-49.41159 -20.81042,-49.41024 -20.81574,-49.41876 -20.82347,-49.42428 -20.82248,-49.42426 -20.82201,-49.42866 -20.82105,-49.43942 -20.81664,-49.44918 -20.81595,-49.45366 -20.80455,-49.45581 -20.80104,-49.45742 -20.79624,-49.45806 -20.79138,-49.45829 -20.79084,-49.44503 -20.78589,-49.44561 -20.78303,-49.43537 -20.78208,-49.43177 -20.78289,-49.43161 -20.78358,-49.42738 -20.78335,-49.42798 -20.77878,-49.42992 -20.77851,-49.42973 -20.77664,-49.42384 -20.77627,-49.42358 -20.78002,-49.42219 -20.77998,-49.41552 -20.78183,-49.41596 -20.78338,-49.41445 -20.78763,-49.41211 -20.78961,-49.41008 -20.78702,-49.40853 -20.78797,-49.40662 -20.78551,-49.40825 -20.78468,-49.40554 -20.78122,-49.40253 -20.77906,-49.40114 -20.7804,-49.39714 -20.78261,-49.39301 -20.78395,-49.39214 -20.78541,-49.3888 -20.78885,-49.38799 -20.79143,-49.39118 -20.79337,-49.4021 -20.80219,-49.40921 -20.8057)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'cidade-da-crianca'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'HB', 'hb', 'sp-sao-jose-do-rio-preto-hb', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.41577 -20.91828,-49.41642 -20.91823,-49.41696 -20.91765,-49.42099 -20.91061,-49.41966 -20.90535,-49.41706 -20.90258,-49.41678 -20.9013,-49.41702 -20.90058,-49.41923 -20.89836,-49.42098 -20.89723,-49.42706 -20.89501,-49.42962 -20.89365,-49.43541 -20.88834,-49.43779 -20.88534,-49.43767 -20.88302,-49.43667 -20.87925,-49.43532 -20.87983,-49.4341 -20.87974,-49.4328 -20.87911,-49.43224 -20.87803,-49.43301 -20.87036,-49.43431 -20.86512,-49.43247 -20.85934,-49.43313 -20.85327,-49.43404 -20.85082,-49.43774 -20.84585,-49.43861 -20.84228,-49.44268 -20.83342,-49.44821 -20.81843,-49.44918 -20.81595,-49.44002 -20.81653,-49.43803 -20.81706,-49.42909 -20.8209,-49.42426 -20.82201,-49.42428 -20.82248,-49.41876 -20.82347,-49.41855 -20.82306,-49.40677 -20.82506,-49.40339 -20.8249,-49.39653 -20.82348,-49.39399 -20.82334,-49.37416 -20.8236,-49.37076 -20.8241,-49.36775 -20.82526,-49.3647 -20.82732,-49.35196 -20.84148,-49.35831 -20.84436,-49.3609 -20.84839,-49.36268 -20.85005,-49.36326 -20.85166,-49.36515 -20.85291,-49.36287 -20.85483,-49.36065 -20.8586,-49.35324 -20.86861,-49.3528 -20.86995,-49.35543 -20.87449,-49.35366 -20.87651,-49.34899 -20.8761,-49.34889 -20.87689,-49.34834 -20.87642,-49.34478 -20.88079,-49.34704 -20.88249,-49.34765 -20.88395,-49.3514 -20.88584,-49.35468 -20.89033,-49.34916 -20.89597,-49.34108 -20.90563,-49.34506 -20.9065,-49.34703 -20.90643,-49.34727 -20.90997,-49.34844 -20.91138,-49.34881 -20.91245,-49.34982 -20.91791,-49.35038 -20.9192,-49.3505 -20.92161,-49.35034 -20.92318,-49.3486 -20.92631,-49.34765 -20.93027,-49.35253 -20.92804,-49.3594 -20.92622,-49.3598 -20.92261,-49.36107 -20.92189,-49.3632 -20.92167,-49.36837 -20.92219,-49.37221 -20.91954,-49.37697 -20.91911,-49.37938 -20.91708,-49.3807 -20.91293,-49.38202 -20.91119,-49.39177 -20.90815,-49.39372 -20.90792,-49.39655 -20.9083,-49.40283 -20.907,-49.40563 -20.90772,-49.40835 -20.90989,-49.41454 -20.91727,-49.41577 -20.91828)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'hb'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Pinheirinho', 'pinheirinho', 'sp-sao-jose-do-rio-preto-pinheirinho', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.41008 -20.78702,-49.41211 -20.78961,-49.41287 -20.78917,-49.41466 -20.78709,-49.41596 -20.78338,-49.41547 -20.78188,-49.42219 -20.77998,-49.42358 -20.78002,-49.42384 -20.77627,-49.42973 -20.77664,-49.42992 -20.77851,-49.42798 -20.77878,-49.42738 -20.78335,-49.43161 -20.78358,-49.43177 -20.78289,-49.43537 -20.78208,-49.44561 -20.78303,-49.44503 -20.78589,-49.45829 -20.79084,-49.45952 -20.78907,-49.45923 -20.78694,-49.45844 -20.7852,-49.45447 -20.7789,-49.45105 -20.77525,-49.44829 -20.76971,-49.44772 -20.76694,-49.44563 -20.7637,-49.44504 -20.76185,-49.44559 -20.75986,-49.44523 -20.75727,-49.44399 -20.75286,-49.44249 -20.75035,-49.44227 -20.74837,-49.44247 -20.7467,-49.44338 -20.74491,-49.44655 -20.74282,-49.44808 -20.74118,-49.45162 -20.73913,-49.45555 -20.73621,-49.45905 -20.73131,-49.46012 -20.72345,-49.46191 -20.71958,-49.46239 -20.7177,-49.46202 -20.71178,-49.46327 -20.7075,-49.46212 -20.69873,-49.46076 -20.69424,-49.46118 -20.6849,-49.45535 -20.6865,-49.45396 -20.6873,-49.4528 -20.68832,-49.45202 -20.69019,-49.44906 -20.69243,-49.44669 -20.69525,-49.44322 -20.69565,-49.43606 -20.6974,-49.43015 -20.70038,-49.42797 -20.70267,-49.42593 -20.70576,-49.4246 -20.70973,-49.4244 -20.71183,-49.42452 -20.71376,-49.42556 -20.71744,-49.42868 -20.72503,-49.42845 -20.72707,-49.42783 -20.72809,-49.42849 -20.72864,-49.42282 -20.74118,-49.42141 -20.74093,-49.42107 -20.74029,-49.4178 -20.753,-49.41631 -20.76037,-49.41547 -20.76049,-49.41377 -20.75979,-49.41336 -20.763,-49.41273 -20.7628,-49.41191 -20.7663,-49.40999 -20.76601,-49.4078 -20.76728,-49.40473 -20.76569,-49.4023 -20.76522,-49.39934 -20.76639,-49.39818 -20.76567,-49.39786 -20.76604,-49.39702 -20.76567,-49.3968 -20.7661,-49.39604 -20.76575,-49.39329 -20.76596,-49.39324 -20.76549,-49.39275 -20.76553,-49.39303 -20.76772,-49.38848 -20.7689,-49.38787 -20.7686,-49.38875 -20.7677,-49.38862 -20.76669,-49.38543 -20.76744,-49.385 -20.76967,-49.38592 -20.7782,-49.38269 -20.77853,-49.3834 -20.77913,-49.38346 -20.7797,-49.38231 -20.78124,-49.38021 -20.78288,-49.38155 -20.78368,-49.3791 -20.78436,-49.38076 -20.78901,-49.38194 -20.7886,-49.38319 -20.78868,-49.38799 -20.79143,-49.3888 -20.78885,-49.39214 -20.78541,-49.39301 -20.78395,-49.39714 -20.78261,-49.40114 -20.7804,-49.40253 -20.77906,-49.40554 -20.78122,-49.40825 -20.78468,-49.40662 -20.78551,-49.40853 -20.78797,-49.41008 -20.78702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'pinheirinho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Represa', 'represa', 'sp-sao-jose-do-rio-preto-represa', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.34246 -20.82684,-49.34295 -20.82682,-49.34385 -20.82597,-49.34327 -20.82798,-49.34447 -20.82798,-49.34851 -20.82484,-49.34876 -20.82046,-49.34991 -20.81753,-49.35324 -20.81364,-49.35662 -20.81129,-49.35312 -20.77872,-49.35232 -20.7755,-49.35099 -20.77244,-49.34898 -20.77433,-49.34668 -20.77284,-49.34294 -20.77116,-49.34218 -20.77034,-49.33954 -20.76948,-49.33824 -20.76821,-49.33473 -20.76617,-49.33457 -20.76562,-49.33315 -20.76453,-49.3291 -20.76418,-49.32764 -20.76569,-49.32616 -20.76382,-49.32625 -20.76307,-49.32705 -20.76222,-49.32153 -20.75918,-49.32131 -20.7594,-49.31923 -20.75856,-49.3181 -20.76077,-49.31784 -20.76438,-49.31675 -20.76522,-49.31498 -20.76567,-49.31183 -20.76771,-49.30525 -20.76431,-49.30429 -20.76465,-49.30325 -20.76592,-49.30131 -20.76736,-49.29885 -20.76809,-49.28838 -20.77017,-49.28537 -20.77041,-49.28212 -20.77012,-49.28158 -20.77222,-49.28004 -20.77448,-49.27746 -20.78195,-49.27753 -20.78374,-49.27856 -20.78731,-49.27835 -20.7893,-49.27696 -20.7908,-49.2743 -20.79242,-49.27213 -20.79298,-49.2714 -20.794,-49.27119 -20.7976,-49.27251 -20.80249,-49.27186 -20.80604,-49.2695 -20.81218,-49.26622 -20.81612,-49.26475 -20.81919,-49.26491 -20.81983,-49.269 -20.82266,-49.27036 -20.82748,-49.27304 -20.83027,-49.27286 -20.8328,-49.27146 -20.83601,-49.27326 -20.83773,-49.27731 -20.8436,-49.28128 -20.84333,-49.28847 -20.84494,-49.29192 -20.84266,-49.29536 -20.84207,-49.29897 -20.8402,-49.30205 -20.83998,-49.303 -20.83953,-49.28844 -20.83,-49.28958 -20.82852,-49.30459 -20.83884,-49.30729 -20.83827,-49.3093 -20.83717,-49.31088 -20.83749,-49.31321 -20.83702,-49.31694 -20.83789,-49.31809 -20.83768,-49.32012 -20.83659,-49.32325 -20.8357,-49.32518 -20.83436,-49.32533 -20.8338,-49.3265 -20.83333,-49.32825 -20.83186,-49.33093 -20.83094,-49.33396 -20.82912,-49.33563 -20.82766,-49.3388 -20.82634,-49.34061 -20.82631,-49.34246 -20.82684),(-49.3214 -20.82725,-49.32334 -20.83128,-49.3192 -20.83302,-49.31684 -20.83402,-49.3149 -20.8321,-49.31324 -20.82881,-49.31417 -20.82841,-49.31502 -20.83002,-49.3214 -20.82725),(-49.33378 -20.82776,-49.33017 -20.82993,-49.3266 -20.83131,-49.32326 -20.82521,-49.32955 -20.82137,-49.33029 -20.82361,-49.33195 -20.82619,-49.33378 -20.82776)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'represa'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Schmitt', 'schmitt', 'sp-sao-jose-do-rio-preto-schmitt', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.30882 -20.89061,-49.31284 -20.89335,-49.31455 -20.89576,-49.31606 -20.90484,-49.31608 -20.90653,-49.31542 -20.90843,-49.316 -20.90991,-49.3174 -20.91106,-49.32 -20.91137,-49.3208 -20.91205,-49.32307 -20.91493,-49.32512 -20.91909,-49.32765 -20.92204,-49.32898 -20.92277,-49.33231 -20.92365,-49.33368 -20.92464,-49.33355 -20.92599,-49.33157 -20.92924,-49.33116 -20.93094,-49.33161 -20.93171,-49.33259 -20.93233,-49.33465 -20.93278,-49.34134 -20.9322,-49.34508 -20.93227,-49.34765 -20.93027,-49.3486 -20.92631,-49.35034 -20.92318,-49.3505 -20.92161,-49.35038 -20.9192,-49.34982 -20.91791,-49.34881 -20.91245,-49.34844 -20.91138,-49.34727 -20.90997,-49.34703 -20.90643,-49.34506 -20.9065,-49.34108 -20.90563,-49.34916 -20.89597,-49.35468 -20.89033,-49.3514 -20.88584,-49.34765 -20.88395,-49.34704 -20.88249,-49.34478 -20.88079,-49.34834 -20.87642,-49.33214 -20.86314,-49.33501 -20.85994,-49.33436 -20.85868,-49.33169 -20.85644,-49.33012 -20.85412,-49.32925 -20.85435,-49.32824 -20.85348,-49.33016 -20.85169,-49.32917 -20.85079,-49.32827 -20.84885,-49.32782 -20.84865,-49.32544 -20.84482,-49.32303 -20.84564,-49.31504 -20.84363,-49.31457 -20.84568,-49.31337 -20.84559,-49.31208 -20.85056,-49.30906 -20.84967,-49.3085 -20.84689,-49.30759 -20.84663,-49.3088 -20.84237,-49.30898 -20.83727,-49.30729 -20.83827,-49.30459 -20.83884,-49.28958 -20.82852,-49.28844 -20.83,-49.303 -20.83953,-49.30205 -20.83998,-49.29854 -20.84028,-49.29643 -20.84146,-49.29521 -20.84211,-49.29192 -20.84266,-49.28847 -20.84494,-49.28128 -20.84333,-49.27731 -20.8436,-49.27326 -20.83773,-49.27146 -20.83601,-49.27043 -20.8381,-49.26724 -20.84133,-49.26571 -20.84229,-49.26289 -20.84298,-49.2621 -20.84351,-49.26097 -20.84578,-49.25832 -20.84862,-49.25615 -20.85343,-49.25631 -20.85788,-49.2556 -20.86076,-49.25643 -20.86214,-49.25816 -20.86385,-49.26346 -20.86714,-49.26565 -20.86945,-49.2692 -20.87148,-49.27013 -20.87366,-49.27211 -20.8763,-49.27281 -20.87973,-49.27452 -20.88205,-49.27568 -20.88208,-49.27823 -20.87948,-49.28145 -20.87775,-49.28919 -20.87552,-49.29165 -20.87568,-49.29573 -20.87775,-49.2977 -20.88013,-49.30056 -20.88251,-49.30306 -20.88964,-49.30604 -20.88985,-49.30882 -20.89061)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'schmitt'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Talhado', 'talhado', 'sp-sao-jose-do-rio-preto-talhado', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.31923 -20.75856,-49.32131 -20.7594,-49.32153 -20.75918,-49.32705 -20.76222,-49.32625 -20.76307,-49.32616 -20.76382,-49.32764 -20.76569,-49.3291 -20.76418,-49.33315 -20.76453,-49.33457 -20.76562,-49.33473 -20.76617,-49.33824 -20.76821,-49.33954 -20.76948,-49.34218 -20.77034,-49.34294 -20.77116,-49.34668 -20.77284,-49.34898 -20.77433,-49.35099 -20.77244,-49.33864 -20.74408,-49.3379 -20.74087,-49.34069 -20.66827,-49.34094 -20.66331,-49.33944 -20.6642,-49.33624 -20.66898,-49.33234 -20.67113,-49.32834 -20.67504,-49.32456 -20.67673,-49.31774 -20.67771,-49.31365 -20.67889,-49.30595 -20.68254,-49.30122 -20.68279,-49.29402 -20.68456,-49.29006 -20.68453,-49.28836 -20.68389,-49.28172 -20.67952,-49.2789 -20.67843,-49.27466 -20.67751,-49.26968 -20.67824,-49.26645 -20.68,-49.26614 -20.68099,-49.26653 -20.68189,-49.27193 -20.68349,-49.27292 -20.68523,-49.27303 -20.68822,-49.27011 -20.69306,-49.27088 -20.69588,-49.27326 -20.70039,-49.27364 -20.70243,-49.27355 -20.70791,-49.27134 -20.71239,-49.27106 -20.71424,-49.27298 -20.71859,-49.27447 -20.72361,-49.27415 -20.72556,-49.27302 -20.72801,-49.27292 -20.73042,-49.27331 -20.732,-49.27545 -20.73523,-49.27563 -20.74004,-49.27621 -20.74366,-49.27916 -20.74984,-49.27913 -20.75408,-49.27948 -20.75584,-49.28313 -20.7616,-49.28307 -20.76352,-49.2818 -20.7669,-49.28212 -20.77012,-49.28537 -20.77041,-49.28838 -20.77017,-49.29885 -20.76809,-49.30131 -20.76736,-49.30325 -20.76592,-49.30429 -20.76465,-49.30525 -20.76431,-49.31183 -20.76771,-49.31498 -20.76567,-49.31675 -20.76522,-49.31784 -20.76438,-49.3181 -20.76077,-49.31923 -20.75856)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'talhado'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José do Rio Preto', 'sao-jose-do-rio-preto', 'Vila Toninho', 'vila-toninho', 'sp-sao-jose-do-rio-preto-vila-toninho', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-do-rio-preto', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-49.3528 -20.86995,-49.35324 -20.86861,-49.36065 -20.8586,-49.36182 -20.85624,-49.36287 -20.85483,-49.36515 -20.85291,-49.36326 -20.85166,-49.36268 -20.85005,-49.3609 -20.84839,-49.35831 -20.84436,-49.35196 -20.84148,-49.36163 -20.83049,-49.35944 -20.82764,-49.35821 -20.8248,-49.35662 -20.81129,-49.35361 -20.81329,-49.35058 -20.81652,-49.34884 -20.82014,-49.34851 -20.82484,-49.34447 -20.82798,-49.34327 -20.82798,-49.34385 -20.82597,-49.34278 -20.82687,-49.34061 -20.82631,-49.33849 -20.82643,-49.33555 -20.82769,-49.33396 -20.82912,-49.33093 -20.83094,-49.32825 -20.83186,-49.3265 -20.83333,-49.32533 -20.8338,-49.32518 -20.83436,-49.32325 -20.8357,-49.32159 -20.83614,-49.31698 -20.83789,-49.31321 -20.83702,-49.31088 -20.83749,-49.30898 -20.83727,-49.3088 -20.84237,-49.30759 -20.84663,-49.3085 -20.84689,-49.30906 -20.84967,-49.31208 -20.85056,-49.31337 -20.84559,-49.31457 -20.84568,-49.31504 -20.84363,-49.32303 -20.84564,-49.32544 -20.84482,-49.32782 -20.84865,-49.32827 -20.84885,-49.32917 -20.85079,-49.33016 -20.85169,-49.32824 -20.85348,-49.32925 -20.85435,-49.33012 -20.85412,-49.33169 -20.85644,-49.33436 -20.85868,-49.33501 -20.85994,-49.33214 -20.86314,-49.34889 -20.87689,-49.34899 -20.8761,-49.35366 -20.87651,-49.35543 -20.87449,-49.3528 -20.86995)),((-49.32929 -20.8213,-49.32326 -20.82521,-49.3266 -20.83131,-49.33017 -20.82993,-49.33378 -20.82776,-49.33282 -20.82718,-49.33029 -20.82361,-49.32929 -20.8213)),((-49.3214 -20.82725,-49.31502 -20.83002,-49.31417 -20.82841,-49.31324 -20.82881,-49.3149 -20.8321,-49.31684 -20.83402,-49.32334 -20.83128,-49.3214 -20.82725)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-do-rio-preto' AND n.slug = 'vila-toninho'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

-- Município: São José dos Campos (3549904) — 35 bairros IBGE CD2022
INSERT INTO public.city_maps (state_code, city_slug, city_name, svg_asset_path, map_active)
VALUES ('SP', 'sao-jose-dos-campos', 'São José dos Campos', '/maps/sp-sao-jose-dos-campos.json', true)
ON CONFLICT (state_code, city_slug) DO UPDATE
  SET city_name = EXCLUDED.city_name,
      svg_asset_path = EXCLUDED.svg_asset_path,
      map_active = EXCLUDED.map_active;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 01', 'setor-socioeconomico-01', 'sp-sao-jose-dos-campos-setor-socioeconomico-01', true, 1)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89823 -23.1498,-45.89533 -23.15064,-45.89451 -23.15195,-45.89321 -23.15174,-45.89086 -23.15487,-45.89723 -23.15377,-45.89966 -23.15469,-45.90194 -23.15751,-45.90276 -23.16076,-45.90267 -23.16172,-45.9036 -23.16283,-45.90503 -23.1637,-45.90756 -23.16675,-45.90962 -23.17114,-45.91263 -23.17346,-45.91418 -23.17394,-45.91468 -23.17377,-45.91476 -23.17156,-45.91381 -23.16938,-45.9154 -23.16799,-45.91673 -23.16813,-45.91769 -23.16773,-45.91852 -23.16813,-45.92134 -23.16815,-45.92162 -23.16769,-45.92082 -23.16673,-45.92137 -23.16577,-45.92201 -23.16597,-45.92211 -23.16679,-45.92258 -23.16695,-45.9234 -23.16653,-45.92345 -23.16506,-45.92477 -23.16538,-45.92539 -23.16474,-45.92706 -23.1644,-45.92828 -23.16471,-45.92978 -23.16413,-45.93252 -23.16407,-45.93152 -23.16222,-45.92939 -23.16224,-45.92585 -23.16026,-45.92372 -23.16097,-45.91954 -23.16068,-45.91818 -23.16005,-45.91678 -23.15841,-45.91601 -23.15798,-45.91738 -23.15656,-45.91815 -23.15478,-45.91901 -23.15468,-45.91926 -23.15422,-45.91834 -23.15324,-45.91801 -23.15336,-45.91812 -23.15182,-45.91993 -23.15379,-45.92081 -23.153,-45.92206 -23.15267,-45.92341 -23.15119,-45.92445 -23.15123,-45.92535 -23.15052,-45.9245 -23.1498,-45.9255 -23.14849,-45.92513 -23.14777,-45.92369 -23.14736,-45.92236 -23.14814,-45.92144 -23.14714,-45.92378 -23.14636,-45.92332 -23.14515,-45.92346 -23.14364,-45.92393 -23.14363,-45.92383 -23.14295,-45.92504 -23.14247,-45.92607 -23.14088,-45.92544 -23.14052,-45.9238 -23.14162,-45.92223 -23.14137,-45.92144 -23.14194,-45.92124 -23.13481,-45.92085 -23.1342,-45.91894 -23.13464,-45.91581 -23.13451,-45.90502 -23.12878,-45.90543 -23.12989,-45.90528 -23.13178,-45.90406 -23.1339,-45.90264 -23.13532,-45.90202 -23.13713,-45.90218 -23.13934,-45.90181 -23.14041,-45.90262 -23.14262,-45.90245 -23.14335,-45.90021 -23.14744,-45.89844 -23.14908,-45.89823 -23.1498)),((-45.91811 -23.11216,-45.91747 -23.11333,-45.91585 -23.11417,-45.91728 -23.11558,-45.91919 -23.11588,-45.92008 -23.11438,-45.92319 -23.11518,-45.92323 -23.11356,-45.92364 -23.11265,-45.91929 -23.11067,-45.91874 -23.11116,-45.91889 -23.11215,-45.91811 -23.11216)),((-45.9125 -23.11491,-45.91288 -23.11383,-45.91248 -23.11317,-45.91358 -23.11224,-45.91307 -23.11181,-45.91289 -23.11091,-45.91319 -23.10994,-45.91167 -23.10908,-45.91127 -23.11212,-45.9125 -23.11491)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-01'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 01A', 'setor-socioeconomico-01a', 'sp-sao-jose-dos-campos-setor-socioeconomico-01a', true, 2)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.94964 -23.16188,-45.9446 -23.16147,-45.94108 -23.16172,-45.93605 -23.16031,-45.93461 -23.16119,-45.93274 -23.1614,-45.93152 -23.16222,-45.9324 -23.16353,-45.93323 -23.16649,-45.93306 -23.16791,-45.93367 -23.16843,-45.93412 -23.17052,-45.94101 -23.16952,-45.94343 -23.16999,-45.94562 -23.17094,-45.964 -23.18748,-45.98121 -23.20167,-45.98183 -23.19951,-45.98448 -23.19659,-45.98741 -23.19474,-45.99202 -23.19281,-45.9914 -23.19079,-45.99195 -23.18986,-45.99438 -23.18973,-45.99361 -23.19107,-45.99439 -23.19206,-45.99502 -23.19197,-45.99577 -23.18891,-45.99725 -23.188,-45.99762 -23.18644,-45.99819 -23.18672,-45.99823 -23.18364,-45.99664 -23.18343,-45.99503 -23.18395,-45.99399 -23.18345,-45.99179 -23.18389,-45.99095 -23.18278,-45.99045 -23.18269,-45.98988 -23.18327,-45.98924 -23.18292,-45.9871 -23.18055,-45.98551 -23.17997,-45.98422 -23.1804,-45.98305 -23.182,-45.98199 -23.18194,-45.98157 -23.18144,-45.98198 -23.17997,-45.97934 -23.17976,-45.97799 -23.17762,-45.97706 -23.17753,-45.97466 -23.17584,-45.97031 -23.17,-45.96733 -23.16739,-45.96572 -23.16699,-45.96293 -23.16432,-45.96193 -23.16276,-45.95947 -23.16242,-45.95867 -23.16177,-45.95766 -23.16202,-45.95376 -23.1615,-45.95131 -23.16249,-45.94964 -23.16188)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-01a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 02', 'setor-socioeconomico-02', 'sp-sao-jose-dos-campos-setor-socioeconomico-02', true, 3)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8938 -23.16864,-45.89427 -23.1665,-45.89535 -23.16557,-45.89604 -23.16774,-45.89579 -23.16915,-45.90363 -23.17092,-45.90448 -23.17014,-45.90514 -23.17011,-45.90756 -23.16675,-45.90503 -23.1637,-45.9036 -23.16283,-45.90267 -23.16172,-45.90276 -23.16076,-45.90194 -23.15751,-45.89929 -23.15441,-45.89723 -23.15377,-45.89022 -23.15516,-45.88922 -23.15618,-45.88518 -23.15851,-45.8819 -23.1625,-45.88004 -23.16322,-45.88032 -23.16431,-45.87767 -23.17184,-45.87849 -23.17286,-45.88082 -23.17116,-45.88128 -23.17149,-45.88118 -23.1735,-45.89331 -23.174,-45.89421 -23.17368,-45.89457 -23.17287,-45.8938 -23.16864)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-02'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 02A', 'setor-socioeconomico-02a', 'sp-sao-jose-dos-campos-setor-socioeconomico-02a', true, 4)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8958 -23.16702,-45.89535 -23.16557,-45.8945 -23.16615,-45.89389 -23.1676,-45.8938 -23.16902,-45.89457 -23.17258,-45.89448 -23.17331,-45.89395 -23.1738,-45.89171 -23.17415,-45.90748 -23.1752,-45.91348 -23.1745,-45.90934 -23.17079,-45.90756 -23.16675,-45.90514 -23.17011,-45.90448 -23.17014,-45.90363 -23.17092,-45.89579 -23.16915,-45.8958 -23.16702)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-02a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 03', 'setor-socioeconomico-03', 'sp-sao-jose-dos-campos-setor-socioeconomico-03', true, 5)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.87563 -23.1746,-45.8687 -23.17575,-45.86757 -23.17712,-45.86682 -23.17939,-45.86961 -23.17957,-45.87481 -23.17648,-45.87688 -23.18044,-45.87818 -23.18645,-45.88135 -23.18884,-45.88352 -23.19215,-45.88517 -23.19831,-45.88586 -23.1994,-45.88617 -23.19711,-45.88564 -23.19448,-45.8883 -23.19398,-45.8888 -23.19243,-45.88946 -23.19177,-45.88994 -23.1921,-45.89237 -23.19208,-45.89354 -23.19267,-45.89333 -23.19253,-45.89419 -23.19251,-45.8946 -23.19153,-45.8928 -23.19073,-45.8894 -23.18739,-45.88876 -23.1854,-45.8887 -23.18205,-45.88933 -23.18026,-45.89133 -23.1781,-45.89088 -23.17807,-45.89113 -23.17675,-45.89214 -23.17677,-45.89242 -23.1763,-45.89277 -23.17657,-45.89298 -23.17578,-45.89455 -23.17513,-45.89508 -23.17438,-45.88118 -23.1735,-45.88128 -23.17149,-45.88082 -23.17116,-45.87849 -23.17286,-45.87767 -23.17184,-45.87714 -23.17287,-45.87557 -23.1738,-45.87563 -23.1746)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-03'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 03A', 'setor-socioeconomico-03a', 'sp-sao-jose-dos-campos-setor-socioeconomico-03a', true, 6)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88865 -23.18443,-45.88899 -23.18653,-45.88954 -23.1876,-45.89322 -23.19103,-45.89559 -23.19165,-45.90339 -23.19182,-45.90862 -23.19539,-45.91047 -23.19301,-45.90917 -23.1882,-45.90914 -23.18491,-45.91061 -23.1849,-45.91126 -23.18337,-45.91456 -23.18186,-45.91557 -23.181,-45.91589 -23.1799,-45.91417 -23.17673,-45.91348 -23.1745,-45.90748 -23.1752,-45.89508 -23.17438,-45.89455 -23.17513,-45.89298 -23.17578,-45.89277 -23.17657,-45.89242 -23.1763,-45.89214 -23.17677,-45.89113 -23.17675,-45.89088 -23.17807,-45.89133 -23.1781,-45.88902 -23.18084,-45.88865 -23.18443)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-03a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 04', 'setor-socioeconomico-04', 'sp-sao-jose-dos-campos-setor-socioeconomico-04', true, 7)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86523 -23.18632,-45.86397 -23.18774,-45.86294 -23.18991,-45.86413 -23.19098,-45.86404 -23.19148,-45.87278 -23.19575,-45.87731 -23.19848,-45.88369 -23.20433,-45.8849 -23.20309,-45.88586 -23.1994,-45.88517 -23.19831,-45.88352 -23.19215,-45.88135 -23.18884,-45.87986 -23.1877,-45.87818 -23.18645,-45.87688 -23.18044,-45.87481 -23.17648,-45.86961 -23.17957,-45.86576 -23.17932,-45.86541 -23.18152,-45.86591 -23.18172,-45.86648 -23.18098,-45.86702 -23.18095,-45.86665 -23.1842,-45.86523 -23.18632)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-04'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 05', 'setor-socioeconomico-05', 'sp-sao-jose-dos-campos-setor-socioeconomico-05', true, 8)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.84004 -23.17947,-45.86404 -23.19148,-45.86413 -23.19098,-45.86294 -23.18991,-45.86397 -23.18774,-45.86674 -23.18394,-45.86702 -23.18075,-45.86591 -23.18172,-45.86541 -23.18152,-45.86576 -23.17932,-45.86682 -23.17939,-45.86757 -23.17712,-45.8687 -23.17575,-45.86569 -23.17624,-45.86267 -23.17622,-45.86224 -23.17464,-45.8604 -23.17303,-45.85855 -23.1727,-45.85496 -23.17316,-45.82195 -23.15737,-45.81943 -23.1692,-45.84004 -23.17947)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-05'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 05A', 'setor-socioeconomico-05a', 'sp-sao-jose-dos-campos-setor-socioeconomico-05a', true, 9)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86589 -23.17621,-45.87563 -23.1746,-45.87561 -23.17375,-45.87745 -23.17242,-45.88032 -23.16408,-45.88004 -23.16322,-45.87813 -23.16299,-45.87686 -23.16167,-45.87684 -23.16003,-45.8776 -23.15778,-45.8778 -23.15568,-45.8775 -23.15286,-45.87668 -23.15086,-45.87596 -23.14985,-45.8743 -23.14886,-45.86796 -23.14877,-45.86686 -23.14811,-45.86501 -23.1455,-45.86413 -23.14503,-45.86329 -23.14498,-45.86095 -23.14617,-45.85989 -23.14626,-45.85936 -23.14574,-45.85937 -23.14368,-45.85837 -23.14335,-45.85483 -23.14354,-45.85268 -23.14425,-45.85159 -23.14512,-45.85004 -23.14787,-45.84866 -23.14815,-45.84786 -23.1472,-45.84847 -23.14341,-45.84813 -23.14209,-45.84708 -23.14108,-45.8446 -23.14047,-45.84527 -23.13849,-45.84521 -23.13699,-45.84457 -23.13639,-45.84344 -23.13626,-45.84123 -23.13743,-45.83983 -23.13778,-45.8383 -23.13735,-45.83748 -23.13633,-45.83711 -23.13501,-45.83736 -23.13382,-45.83811 -23.13302,-45.84131 -23.13238,-45.84223 -23.13153,-45.84213 -23.13002,-45.8408 -23.12754,-45.84041 -23.12536,-45.83974 -23.12475,-45.83877 -23.12533,-45.83699 -23.12744,-45.83624 -23.12753,-45.83533 -23.12677,-45.83422 -23.12782,-45.83351 -23.1314,-45.824 -23.15198,-45.82092 -23.1569,-45.85496 -23.17316,-45.85976 -23.1728,-45.86224 -23.17464,-45.86267 -23.17622,-45.86589 -23.17621)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-05a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 06', 'setor-socioeconomico-06', 'sp-sao-jose-dos-campos-setor-socioeconomico-06', true, 10)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.76559 -23.14206,-45.81943 -23.1692,-45.82195 -23.15737,-45.8024 -23.14799,-45.79238 -23.14097,-45.78285 -23.13604,-45.76618 -23.13012,-45.76036 -23.12855,-45.75996 -23.12951,-45.75785 -23.13063,-45.75687 -23.13207,-45.75689 -23.13323,-45.75615 -23.13438,-45.75617 -23.13663,-45.75701 -23.13776,-45.76559 -23.14206)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-06'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 06A', 'setor-socioeconomico-06a', 'sp-sao-jose-dos-campos-setor-socioeconomico-06a', true, 11)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.79961 -23.10171,-45.79661 -23.10241,-45.79546 -23.10305,-45.79425 -23.10441,-45.79368 -23.10673,-45.79235 -23.10759,-45.79161 -23.1076,-45.7903 -23.10679,-45.79024 -23.10322,-45.78956 -23.10249,-45.78807 -23.10239,-45.78714 -23.10368,-45.78828 -23.1069,-45.78654 -23.1084,-45.78601 -23.10943,-45.78722 -23.11146,-45.7858 -23.11191,-45.78444 -23.11172,-45.78164 -23.11009,-45.77915 -23.11011,-45.77858 -23.11101,-45.77868 -23.11213,-45.77987 -23.11432,-45.77893 -23.11524,-45.77769 -23.1152,-45.77705 -23.11448,-45.77576 -23.10911,-45.77663 -23.10558,-45.77604 -23.105,-45.77544 -23.10496,-45.77469 -23.10515,-45.77257 -23.10716,-45.77187 -23.1094,-45.77175 -23.11394,-45.77077 -23.11505,-45.76985 -23.11514,-45.76756 -23.11655,-45.7659 -23.11592,-45.7651 -23.11476,-45.76578 -23.11181,-45.76519 -23.11079,-45.76298 -23.11124,-45.76209 -23.11365,-45.76082 -23.11454,-45.75955 -23.11396,-45.7584 -23.11178,-45.75626 -23.11143,-45.75535 -23.11193,-45.75452 -23.11341,-45.75492 -23.11593,-45.75431 -23.11666,-45.75229 -23.11751,-45.75251 -23.11857,-45.75287 -23.11877,-45.75526 -23.11866,-45.75649 -23.11898,-45.75698 -23.1204,-45.75916 -23.123,-45.75924 -23.12611,-45.76036 -23.12855,-45.76246 -23.12889,-45.77931 -23.13456,-45.78544 -23.13751,-45.79238 -23.14097,-45.8024 -23.14799,-45.82092 -23.1569,-45.824 -23.15198,-45.83351 -23.1314,-45.83422 -23.12782,-45.83533 -23.12677,-45.83449 -23.12516,-45.83455 -23.12382,-45.83536 -23.12223,-45.83635 -23.12132,-45.83696 -23.11994,-45.83672 -23.11895,-45.835 -23.11802,-45.83346 -23.11845,-45.83098 -23.12112,-45.82971 -23.12149,-45.82844 -23.12126,-45.82602 -23.11948,-45.82422 -23.11958,-45.8224 -23.12063,-45.81831 -23.11826,-45.81813 -23.11771,-45.81882 -23.11609,-45.81989 -23.11488,-45.82158 -23.11398,-45.82193 -23.11304,-45.82091 -23.1109,-45.82036 -23.10847,-45.81581 -23.1084,-45.81247 -23.11096,-45.81027 -23.10989,-45.80693 -23.11013,-45.80677 -23.10939,-45.80783 -23.10821,-45.81071 -23.10663,-45.8116 -23.10568,-45.81156 -23.1044,-45.81103 -23.1035,-45.80904 -23.10304,-45.8074 -23.10354,-45.80606 -23.10507,-45.80569 -23.10638,-45.80577 -23.10863,-45.8053 -23.10955,-45.80451 -23.10997,-45.80329 -23.10989,-45.80025 -23.10878,-45.79976 -23.1082,-45.79966 -23.10715,-45.80007 -23.10652,-45.80096 -23.10619,-45.8032 -23.1067,-45.80445 -23.10652,-45.80515 -23.10585,-45.80464 -23.10439,-45.80109 -23.10123,-45.79961 -23.10171)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-06a'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 07', 'setor-socioeconomico-07', 'sp-sao-jose-dos-campos-setor-socioeconomico-07', true, 12)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.8084 -23.21634,-45.81219 -23.219,-45.81309 -23.21848,-45.81376 -23.21697,-45.81724 -23.2123,-45.81495 -23.20963,-45.8177 -23.20786,-45.81909 -23.20739,-45.82005 -23.20596,-45.82035 -23.20473,-45.82352 -23.20272,-45.82525 -23.20251,-45.82975 -23.20318,-45.83031 -23.20255,-45.83419 -23.20224,-45.8376 -23.20087,-45.84118 -23.1955,-45.84237 -23.19437,-45.84317 -23.19429,-45.84437 -23.19259,-45.84558 -23.19161,-45.84717 -23.18547,-45.8274 -23.18401,-45.82574 -23.18361,-45.81176 -23.17734,-45.81265 -23.17291,-45.81754 -23.17405,-45.81979 -23.16939,-45.78753 -23.15313,-45.78275 -23.15923,-45.77962 -23.16146,-45.79395 -23.16894,-45.80625 -23.17454,-45.80422 -23.17765,-45.80446 -23.17964,-45.80422 -23.18403,-45.80462 -23.18514,-45.80654 -23.18851,-45.80662 -23.18986,-45.80768 -23.19278,-45.8069 -23.19574,-45.80588 -23.19698,-45.80542 -23.19864,-45.8054 -23.20234,-45.80466 -23.20532,-45.7998 -23.20577,-45.78759 -23.20476,-45.78812 -23.20626,-45.79047 -23.20788,-45.79083 -23.20876,-45.78945 -23.21146,-45.78252 -23.22056,-45.78487 -23.21953,-45.78583 -23.21958,-45.78826 -23.22134,-45.79244 -23.22274,-45.79379 -23.22283,-45.79516 -23.22077,-45.80462 -23.2136,-45.8084 -23.21634)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-07'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 08', 'setor-socioeconomico-08', 'sp-sao-jose-dos-campos-setor-socioeconomico-08', true, 13)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.81949 -23.16994,-45.81754 -23.17405,-45.81265 -23.17291,-45.81176 -23.17734,-45.82574 -23.18361,-45.8274 -23.18401,-45.84717 -23.18547,-45.84558 -23.19161,-45.84437 -23.19259,-45.84317 -23.19429,-45.84223 -23.19447,-45.83995 -23.19707,-45.8399 -23.19773,-45.8376 -23.20087,-45.83664 -23.20144,-45.83639 -23.20232,-45.84688 -23.20861,-45.84872 -23.20601,-45.85154 -23.20401,-45.85452 -23.20089,-45.85918 -23.1987,-45.86056 -23.19754,-45.86404 -23.19148,-45.81979 -23.16939,-45.81949 -23.16994)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-08'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 09', 'setor-socioeconomico-09', 'sp-sao-jose-dos-campos-setor-socioeconomico-09', true, 14)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.84558 -23.21577,-45.84617 -23.21854,-45.84484 -23.22556,-45.8453 -23.22655,-45.84615 -23.22454,-45.85051 -23.21966,-45.85203 -23.2203,-45.85264 -23.22159,-45.85519 -23.22073,-45.85425 -23.21915,-45.8542 -23.21813,-45.85714 -23.21373,-45.85717 -23.20986,-45.86096 -23.20524,-45.86163 -23.20264,-45.8629 -23.2012,-45.86411 -23.19988,-45.86576 -23.1965,-45.86852 -23.19371,-45.86404 -23.19148,-45.86056 -23.19754,-45.85918 -23.1987,-45.85452 -23.20089,-45.85154 -23.20401,-45.84872 -23.20601,-45.84688 -23.20861,-45.83639 -23.20232,-45.83581 -23.2045,-45.83269 -23.20716,-45.83142 -23.20934,-45.8318 -23.21635,-45.8271 -23.22392,-45.82923 -23.22643,-45.83481 -23.22982,-45.83841 -23.22241,-45.83957 -23.22128,-45.84183 -23.22028,-45.84348 -23.2177,-45.84558 -23.21577)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-09'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 10', 'setor-socioeconomico-10', 'sp-sao-jose-dos-campos-setor-socioeconomico-10', true, 15)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88284 -23.2053,-45.88374 -23.20438,-45.87731 -23.19848,-45.86856 -23.19364,-45.86576 -23.1965,-45.86411 -23.19988,-45.86163 -23.20264,-45.86096 -23.20524,-45.85717 -23.20986,-45.85716 -23.21368,-45.8543 -23.21782,-45.85425 -23.21915,-45.85519 -23.22073,-45.85374 -23.22151,-45.85358 -23.22367,-45.85289 -23.22538,-45.85318 -23.22591,-45.8554 -23.22653,-45.85597 -23.22782,-45.85436 -23.22988,-45.85322 -23.23375,-45.85236 -23.23489,-45.85035 -23.23458,-45.84928 -23.2351,-45.84854 -23.23833,-45.84782 -23.23932,-45.84593 -23.24039,-45.84522 -23.2443,-45.84377 -23.2455,-45.84536 -23.24562,-45.85211 -23.24922,-45.85563 -23.249,-45.8617 -23.24717,-45.86309 -23.24647,-45.8668 -23.24342,-45.86742 -23.24188,-45.86957 -23.2311,-45.88336 -23.2137,-45.88309 -23.21332,-45.88373 -23.20995,-45.88449 -23.20877,-45.88213 -23.2079,-45.88204 -23.20729,-45.88284 -23.2053)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-10'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 11', 'setor-socioeconomico-11', 'sp-sao-jose-dos-campos-setor-socioeconomico-11', true, 16)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.86443 -23.2749,-45.86747 -23.27672,-45.86862 -23.27513,-45.86777 -23.2739,-45.87036 -23.27462,-45.87224 -23.27446,-45.87325 -23.27526,-45.87548 -23.27597,-45.88148 -23.2759,-45.88482 -23.2748,-45.88442 -23.26828,-45.8824 -23.26871,-45.88143 -23.26716,-45.88217 -23.26618,-45.88147 -23.26552,-45.88167 -23.26504,-45.88351 -23.26542,-45.88381 -23.2635,-45.8815 -23.26087,-45.87861 -23.25977,-45.87991 -23.25688,-45.88219 -23.256,-45.88254 -23.2536,-45.88211 -23.25307,-45.88306 -23.25109,-45.88226 -23.24957,-45.8821 -23.24795,-45.88182 -23.24745,-45.87908 -23.24697,-45.87671 -23.24725,-45.87574 -23.24698,-45.87425 -23.24795,-45.87415 -23.24871,-45.87346 -23.24856,-45.87355 -23.24928,-45.87298 -23.24922,-45.87299 -23.24966,-45.87245 -23.24971,-45.87241 -23.25032,-45.87143 -23.25081,-45.87154 -23.25135,-45.86933 -23.25528,-45.86773 -23.25441,-45.86515 -23.254,-45.86535 -23.25131,-45.86352 -23.25102,-45.86186 -23.25005,-45.86186 -23.24795,-45.86309 -23.24647,-45.86086 -23.24752,-45.84001 -23.25439,-45.83127 -23.26046,-45.8206 -23.26719,-45.82812 -23.26974,-45.83663 -23.27491,-45.83892 -23.27586,-45.84335 -23.27699,-45.84958 -23.27772,-45.8496 -23.27718,-45.85003 -23.27692,-45.8492 -23.27531,-45.85295 -23.27173,-45.85452 -23.27089,-45.85479 -23.26979,-45.8566 -23.26906,-45.85683 -23.26841,-45.85801 -23.26775,-45.85889 -23.26789,-45.86025 -23.26896,-45.85555 -23.27257,-45.85678 -23.27541,-45.85746 -23.27819,-45.8582 -23.2777,-45.85903 -23.27898,-45.86088 -23.2793,-45.86153 -23.27861,-45.86161 -23.27746,-45.86278 -23.27733,-45.86443 -23.2749)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-11'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 12', 'setor-socioeconomico-12', 'sp-sao-jose-dos-campos-setor-socioeconomico-12', true, 17)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.89694 -23.2965,-45.89776 -23.29547,-45.89889 -23.29569,-45.90101 -23.29473,-45.90439 -23.29462,-45.90548 -23.29333,-45.90634 -23.29328,-45.90616 -23.29245,-45.90671 -23.29232,-45.90815 -23.29072,-45.90932 -23.28788,-45.91039 -23.28727,-45.90974 -23.28548,-45.91014 -23.28496,-45.91115 -23.28477,-45.91143 -23.28413,-45.91132 -23.28308,-45.9119 -23.2823,-45.91194 -23.28109,-45.91283 -23.27923,-45.91264 -23.27649,-45.91341 -23.27609,-45.91412 -23.27472,-45.9153 -23.27369,-45.91415 -23.27308,-45.91268 -23.2711,-45.91292 -23.26669,-45.91208 -23.26369,-45.90461 -23.27168,-45.90121 -23.27,-45.90186 -23.26885,-45.89648 -23.26606,-45.89821 -23.26338,-45.89466 -23.26097,-45.89403 -23.26231,-45.89303 -23.26156,-45.89195 -23.26303,-45.89171 -23.26402,-45.89134 -23.26393,-45.88876 -23.26662,-45.88813 -23.26785,-45.88812 -23.27056,-45.88785 -23.27081,-45.88704 -23.2712,-45.88672 -23.26912,-45.88459 -23.26826,-45.88442 -23.26886,-45.88482 -23.2748,-45.88148 -23.2759,-45.87548 -23.27597,-45.87325 -23.27526,-45.87224 -23.27446,-45.87036 -23.27462,-45.86777 -23.2739,-45.86862 -23.27513,-45.86747 -23.27672,-45.86443 -23.2749,-45.86278 -23.27733,-45.86161 -23.27746,-45.86153 -23.27861,-45.86088 -23.2793,-45.85903 -23.27898,-45.8582 -23.2777,-45.85746 -23.27819,-45.85678 -23.27541,-45.85555 -23.27257,-45.86025 -23.26896,-45.85936 -23.26806,-45.85801 -23.26775,-45.85683 -23.26841,-45.8566 -23.26906,-45.85469 -23.26987,-45.85452 -23.27089,-45.85295 -23.27173,-45.8492 -23.27531,-45.85003 -23.27692,-45.8496 -23.27718,-45.84958 -23.27772,-45.85293 -23.27813,-45.85518 -23.27918,-45.86638 -23.28791,-45.87839 -23.29928,-45.87901 -23.29814,-45.88505 -23.29943,-45.88633 -23.29871,-45.88682 -23.29771,-45.89067 -23.29616,-45.8959 -23.29689,-45.89694 -23.2965)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-12'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 13', 'setor-socioeconomico-13', 'sp-sao-jose-dos-campos-setor-socioeconomico-13', true, 18)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.88351 -23.26542,-45.88167 -23.26504,-45.88147 -23.26552,-45.88216 -23.26597,-45.88143 -23.26716,-45.8824 -23.26871,-45.88407 -23.26817,-45.88672 -23.26912,-45.88726 -23.27118,-45.88812 -23.27056,-45.88813 -23.26785,-45.88876 -23.26662,-45.88961 -23.26598,-45.88946 -23.26572,-45.89134 -23.26393,-45.89171 -23.26402,-45.89195 -23.26303,-45.89303 -23.26156,-45.89403 -23.26231,-45.8945 -23.26113,-45.89522 -23.26124,-45.89593 -23.26009,-45.89437 -23.25412,-45.89134 -23.25133,-45.89057 -23.25152,-45.8896 -23.24989,-45.89024 -23.2462,-45.89209 -23.24216,-45.89235 -23.24031,-45.89353 -23.23815,-45.89341 -23.23617,-45.89112 -23.23481,-45.88054 -23.2354,-45.88065 -23.23707,-45.87932 -23.23654,-45.87642 -23.23709,-45.877 -23.2395,-45.8769 -23.2424,-45.87763 -23.24372,-45.87703 -23.24566,-45.87618 -23.24695,-45.87671 -23.24725,-45.879 -23.24697,-45.88182 -23.24745,-45.88226 -23.24957,-45.88306 -23.25109,-45.88211 -23.25307,-45.88254 -23.2536,-45.88219 -23.256,-45.87991 -23.25688,-45.87861 -23.25977,-45.8815 -23.26087,-45.88302 -23.26249,-45.88381 -23.2635,-45.88351 -23.26542)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-13'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 14', 'setor-socioeconomico-14', 'sp-sao-jose-dos-campos-setor-socioeconomico-14', true, 19)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.87717 -23.23682,-45.87951 -23.23655,-45.88065 -23.23707,-45.88054 -23.2354,-45.89112 -23.23481,-45.89341 -23.23617,-45.89294 -23.23208,-45.89345 -23.22993,-45.89647 -23.22352,-45.89648 -23.22289,-45.89966 -23.21999,-45.89995 -23.21966,-45.89178 -23.21203,-45.87856 -23.22457,-45.87753 -23.22956,-45.87646 -23.23052,-45.87589 -23.23249,-45.87511 -23.23297,-45.87567 -23.23439,-45.87487 -23.23577,-45.87482 -23.23661,-45.87562 -23.23721,-45.87718 -23.23707,-45.87717 -23.23682)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-14'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 15', 'setor-socioeconomico-15', 'sp-sao-jose-dos-campos-setor-socioeconomico-15', true, 20)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90099 -23.22704,-45.90096 -23.22061,-45.89995 -23.21966,-45.89648 -23.22289,-45.8933 -23.23039,-45.89293 -23.234,-45.89353 -23.23815,-45.89221 -23.24066,-45.89209 -23.24216,-45.8907 -23.24478,-45.89031 -23.24694,-45.88988 -23.24753,-45.8896 -23.24989,-45.89042 -23.25114,-45.89057 -23.25152,-45.89134 -23.25133,-45.89437 -23.25412,-45.89598 -23.25955,-45.89514 -23.26128,-45.89821 -23.26338,-45.89648 -23.26606,-45.90186 -23.26885,-45.90121 -23.27,-45.90461 -23.27168,-45.91208 -23.26369,-45.90671 -23.24223,-45.90115 -23.23047,-45.90099 -23.22704)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-15'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;

INSERT INTO public.neighborhoods (state_code, city_name, city_slug, name, slug, svg_region_id, active, display_order)
VALUES ('SP', 'São José dos Campos', 'sao-jose-dos-campos', 'Setor Socioeconômico 16', 'setor-socioeconomico-16', 'sp-sao-jose-dos-campos-setor-socioeconomico-16', true, 21)
ON CONFLICT (state_code, city_slug, slug) DO UPDATE
  SET name = EXCLUDED.name,
      svg_region_id = EXCLUDED.svg_region_id,
      display_order = EXCLUDED.display_order;
INSERT INTO public.territory_boundaries (territory_type, state_code, city_slug, neighborhood_id, geom, source_name, source_license, active)
SELECT 'neighborhood', 'SP', 'sao-jose-dos-campos', n.id,
  extensions.ST_Multi(extensions.ST_MakeValid(extensions.ST_GeomFromText('MULTIPOLYGON(((-45.90242 -23.23313,-45.90671 -23.24223,-45.9082 -23.24831,-45.90794 -23.24807,-45.91289 -23.26639,-45.91268 -23.2711,-45.91415 -23.27308,-45.91541 -23.27358,-45.91707 -23.2691,-45.92065 -23.26452,-45.92121 -23.26308,-45.92249 -23.26215,-45.925 -23.26147,-45.92638 -23.26054,-45.929 -23.25783,-45.93055 -23.25711,-45.93373 -23.25697,-45.9352 -23.25815,-45.9389 -23.25909,-45.94022 -23.25995,-45.94779 -23.25802,-45.92619 -23.24399,-45.90096 -23.22061,-45.90113 -23.23036,-45.90242 -23.23313)))', 4326))),
  'IBGE Censo Demográfico 2022 (SP_bairros_CD2022)', 'Dados Abertos IBGE', true
FROM public.neighborhoods n
WHERE n.state_code = 'SP' AND n.city_slug = 'sao-jose-dos-campos' AND n.slug = 'setor-socioeconomico-16'
ON CONFLICT (neighborhood_id) WHERE territory_type = 'neighborhood' DO UPDATE
  SET geom = EXCLUDED.geom,
      source_name = EXCLUDED.source_name,
      active = true;
COMMIT;
