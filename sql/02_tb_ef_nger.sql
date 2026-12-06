-- tb_ef_nger
-- Source: Table 1 from https://www.dcceew.gov.au/climate-change/publications/national-greenhouse-accounts-factors-2024
-- Raw file: data/raw/national-greenhouse-account-factors-2024.xlsx -> Table 1 copied and saved as csv to data/raw/nga_2024_table1_scope2.csv 

drop table if exists dc_au.tb_ef_nger cascade;

create table dc_au.tb_ef_nger (
id_ef int primary key,
abreviation varchar,
location varchar,
scp_2_ef float8);

comment on table dc_au.tb_ef_nger is 'Scope 2 location-based factors (kg CO2-e/kWh). Source: https://www.dcceew.gov.au/climate-change/publications/national-greenhouse-accounts-factors-2024, Table 1.';
