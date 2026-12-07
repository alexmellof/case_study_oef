-- Scope 2 per data centre: company MWh split by state share and sites, times the state factor. It is a calculation, not a measurement
create or replace  view dc_au.vw_site_emissions as 
with energy_per_state as (
SELECT vw_company_state_share.*, ("net energy consumed (gj)"/3.6) as net_energy_mwh,  ("net energy consumed (gj)"/3.6)*state_share as net_energy_mwh_per_state,
(("net energy consumed (gj)"/3.6)*state_share)/n_sites as net_energy_mwh_per_state_per_site
FROM dc_au.vw_company_state_share left join dc_au.tb_company_emissions on vw_company_state_share.organisation_name=tb_company_emissions."organisation name"
order by id_company_state_share), 

site_ef as (
SELECT tb_dc_nger_de_para.id_dc_location, organisation_name,  match_confidence, study_status, tb_dc_nger_de_para.id_ef, geom, state_name, scp_2_ef
FROM dc_au.tb_dc_nger_de_para
join dc_au.vw_dc_state_geo on tb_dc_nger_de_para.id_dc_location = vw_dc_state_geo.id_dc_location
join dc_au.tb_ef_nger
 ON study_status like 'IN%' and tb_dc_nger_de_para.is_considered and tb_dc_nger_de_para.id_ef = tb_ef_nger.id_ef)
 
 select row_number() over() as id_site_emission,site_ef.*,net_energy_mwh_per_state_per_site,net_energy_mwh_per_state_per_site*site_ef.scp_2_ef as scope_2_emission_tco2_e from  site_ef join energy_per_state on site_ef.organisation_name= energy_per_state.organisation_name and site_ef.state_name = energy_per_state.state_name;

comment on view dc_au.vw_site_emissions is 'Company energy (MWh)  split by state share and sites and multiplied by the state factor. ';