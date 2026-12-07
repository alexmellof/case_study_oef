-- checks: compare with the expected values in the README
select count(*) as n_companies, count(distinct "organisation name") from dc_au.tb_company_emissions;                 -- 398 / 398
select count(*) from dc_au.tb_dc_geo;                                                                                   -- 146 (OSM export of 2026-12-06)
select count(*) from dc_au.vw_dc_state_geo where state_name is null;                                                   -- 0
select count(*) from dc_au.tb_dc_nger_de_para where organisation_name is not null and id_company_emissions is null;    -- 0 (name not found in NGER)
select a.id_dc_location from dc_au.tb_dc_nger_de_para a join dc_au.tb_dc_geo b using(id_dc_location) where a.osm_id <> b."@id"; -- 0 rows (de-para aligned with OSM ids)
select organisation_name, count(*) as sites, round(sum(net_energy_mwh_per_state_per_site)::numeric) as mwh, round(sum(scope_2_emission_tco2_e)::numeric) as t
from dc_au.vw_site_emissions group by rollup(organisation_name) order by 1;                                             -- total 65 sites, 3,100,269 MWh, 2,079,273 t
