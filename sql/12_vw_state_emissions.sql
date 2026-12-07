-- Now I did the Scope 2 totals per each state, from vw_site_emissions.
create or replace view dc_au.vw_state_emissions as 
select state_name, count(*) as n_sites, sum(net_energy_mwh_per_state_per_site)/1000 as gwh, sum(scope_2_emission_tco2_e) as scope_2_tco2_e,
100*sum(scope_2_emission_tco2_e)/(select sum(scope_2_emission_tco2_e) from dc_au.vw_site_emissions) as pct
from dc_au.vw_site_emissions group by 1 order by 4 desc;

comment on view dc_au.vw_state_emissions is 'Now I did the Scope 2 totals per each state, from vw_site_emissions';