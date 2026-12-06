
-- ADRESS: https://cer.gov.au/document/greenhouse-and-energy-information-registered-corporation-2024-25
-- Raw file: data/raw/greenhouse-and-energy-information-registered-corporation-2024-25-0.csv

drop table if exists dc_au.tb_company_emissions cascade;

create table dc_au.tb_company_emissions (
id_company_emissions serial primary key,
"organisation name" varchar,
"identifying details" varchar,
"total scope 1 emissions (t co2-e)" float8,
"total scope 2 emissions (t co2-e)" float8,
"net energy consumed (gj)" float8,
"important notes" varchar);

comment on table dc_au.tb_company_emissions is 'Adress: https://cer.gov.au/document/greenhouse-and-energy-information-registered-corporation-2024-25
Emissions reported in scope 2 (location based fiscal year). ';