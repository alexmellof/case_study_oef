-- Validation: calculated factor vs implied factor (reported Scope 2 / MWh) per company.
create or replace view dc_au.vw_calc_factor_vs_induced_factor as 
SELECT "organisation name", "total scope 2 emissions (t co2-e)", "net energy consumed (gj)"/3.6 as mwh_energy,"total scope 2 emissions (t co2-e)"/("net energy consumed (gj)"::numeric/3.6)
as induced_factor,
calculated_factor 
FROM dc_au.tb_company_emissions, dc_au.vw_company_calculated_factor
where "organisation name" = organisation_name;

comment on view dc_au.vw_calc_factor_vs_induced_factor is 'It is a Validation step: to verify the calculated factor vs implied factor per company. It shows that the factors are close except for the HMC Digital.
This could be due to the weight I add to each facility. For better understanding I''d need to investigate it';