# Ordem Oficial de Execução — Geometrias Territoriais SP (Supabase SQL Editor)

> **Importante:** o antigo seed parcial `iskra_v4_sp_bairros_cd2022_seed.sql` (11 cidades) foi **removido e substituído integralmente** pelos lotes completos abaixo para evitar execução duplicada.
> As geometrias e o mapa de `SP/sao-paulo` criados na Fase 2 (`iskra_v4_territory_boundaries_seed.sql`) são preservados integralmente.

## Pré-requisitos já aplicados
1. `supabase/migrations/202612200001_iskra_v4_phase1_schema.sql`
2. `supabase/migrations/202612200002_iskra_v4_phase1_rls_storage_rpcs.sql`
3. `supabase/seed/iskra_v4_neighborhoods_seed.sql`
4. `supabase/migrations/202612200003_iskra_v4_phase2_dominio_postgis.sql`
5. `supabase/seed/iskra_v4_territory_boundaries_seed.sql`

## Etapa 1 — Migration 0004 (Obrigatória antes dos lotes)
Execute no **SQL Editor** do Supabase:
1. `supabase/migrations/202612200004_iskra_v4_territory_boundaries_uniqueness.sql`
   - Cria os índices únicos parciais em `public.territory_boundaries` que habilitam `ON CONFLICT` idempotente;
   - Reforça `public.resolve_territory_from_point` com `extensions.ST_Covers`, prioridade estrita `neighborhood > city > state`, `SECURITY DEFINER`, `SET search_path = ''` e execução restrita a `service_role`.

## Etapa 2 — Bairros IBGE CD2022 (58 municípios / 2.170 bairros + `city_maps`)
Execute em ordem numérica (`01` a `10`) — todos os lotes têm entre 155 KB e 390 KB e são 100% idempotentes:
1. `supabase/seed/sp_cd2022_batches/01_sp_cd2022_bairros.sql`
2. `supabase/seed/sp_cd2022_batches/02_sp_cd2022_bairros.sql`
3. `supabase/seed/sp_cd2022_batches/03_sp_cd2022_bairros.sql`
4. `supabase/seed/sp_cd2022_batches/04_sp_cd2022_bairros.sql`
5. `supabase/seed/sp_cd2022_batches/05_sp_cd2022_bairros.sql`
6. `supabase/seed/sp_cd2022_batches/06_sp_cd2022_bairros.sql`
7. `supabase/seed/sp_cd2022_batches/07_sp_cd2022_bairros.sql`
8. `supabase/seed/sp_cd2022_batches/08_sp_cd2022_bairros.sql`
9. `supabase/seed/sp_cd2022_batches/09_sp_cd2022_bairros.sql`
10. `supabase/seed/sp_cd2022_batches/10_sp_cd2022_bairros.sql`

## Etapa 3 — Malha Municipal IBGE 2025 (645 municípios de SP · `location_scope = 'city'`)
Execute em ordem numérica (`01` a `09`) — todos os lotes têm entre 128 KB e 389 KB e são 100% idempotentes:
1. `supabase/seed/sp_municipios_batches/01_sp_municipios_2025.sql`
2. `supabase/seed/sp_municipios_batches/02_sp_municipios_2025.sql`
3. `supabase/seed/sp_municipios_batches/03_sp_municipios_2025.sql`
4. `supabase/seed/sp_municipios_batches/04_sp_municipios_2025.sql`
5. `supabase/seed/sp_municipios_batches/05_sp_municipios_2025.sql`
6. `supabase/seed/sp_municipios_batches/06_sp_municipios_2025.sql`
7. `supabase/seed/sp_municipios_batches/07_sp_municipios_2025.sql`
8. `supabase/seed/sp_municipios_batches/08_sp_municipios_2025.sql`
9. `supabase/seed/sp_municipios_batches/09_sp_municipios_2025.sql`

## Verificação pós-execução recomendada (SQL Editor)
```sql
SELECT territory_type, count(*)
FROM public.territory_boundaries
WHERE active = true
GROUP BY territory_type
ORDER BY territory_type;

-- Deve retornar location_scope = 'neighborhood' (Ribeirão Preto tem 55 bairros CD2022)
SELECT * FROM public.resolve_territory_from_point(-21.1775, -47.8103);

-- Devem retornar location_scope = 'city' (Guaíra, Barretos, Colina, Franca)
SELECT 'guaira' AS city, * FROM public.resolve_territory_from_point(-20.3186, -48.3114)
UNION ALL
SELECT 'barretos', * FROM public.resolve_territory_from_point(-20.5572, -48.5678)
UNION ALL
SELECT 'colina', * FROM public.resolve_territory_from_point(-20.7136, -48.5411)
UNION ALL
SELECT 'franca', * FROM public.resolve_territory_from_point(-20.5386, -47.4008);
```
