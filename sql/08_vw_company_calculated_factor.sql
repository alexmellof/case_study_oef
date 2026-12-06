-- Scope 2 factor per company, weighted by number of sites per state (NGA 2024 Table 1).
create or replace view dc_au.vw_company_calculated_factor as 
with from_to as (
SELECT a.*,organisation_name, id_company_emissions,match_confidence
FROM dc_au.vw_dc_state_geo a   join (select * from dc_au.tb_dc_nger_de_para where study_status like 'IN%' and is_considered)b
on a.id_dc_location = b.id_dc_location), 

company_count_state as (
select organisation_name,state_name,count(id_dc_location) from from_to
group by 1,2 order by 1),

abr_state as (
select *,
case WHEN state_name = 'South Australia' then 'SA'
	 when state_name = 'Northern Territory' then 'NT'
	 when state_name = 'Western Australia' then 'WA'
	 when state_name = 'New South Wales' then 'NSW'
	 when state_name = 'Victoria' then 'VIC'
	 when state_name = 'Australian Capital Territory' then 'NSW'
	 when state_name = 'Queensland' then 'QLD' 
	 when state_name = 'Tasmania' then 'TAS' end as abreviation 
	 from company_count_state),

company_factor_state as (
select abr_state.*, scp_2_ef, scp_2_ef*count as pounded_factor from abr_state left join dc_au.tb_ef_nger on abr_state.abreviation = tb_ef_nger.abreviation 
order by 1,2),

total_sites as (
select organisation_name, sum(count) as total from company_factor_state group by 1 ),

agregation as (
select company_factor_state.organisation_name, total, sum(pounded_factor) from company_factor_state, total_sites 
where total_sites.organisation_name = company_factor_state.organisation_name group by 1,2)

select row_number() over() as id_company_factor, organisation_name, sum/total::float8 as calculated_factor from agregation;

comment on view dc_au.vw_company_calculated_factor is 'Scope 2 factor per company, weighted by number of sites per state (NGA 2024 Table 1).';