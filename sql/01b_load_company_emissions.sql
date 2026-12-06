-- run with psql from the repo root (\copy reads the file on the client side)
create temp table stg_nger (org text, ident text, s1 text, s2 text, gj text, notes text);
\copy stg_nger from 'data/raw/greenhouse-and-energy-information-registered-corporation-2024-25-0.csv' with (format csv, header true, encoding 'WIN1252')
insert into dc_au.tb_company_emissions ("organisation name","identifying details","total scope 1 emissions (t co2-e)","total scope 2 emissions (t co2-e)","net energy consumed (gj)","important notes")
select org, ident, replace(s1,',','')::float8, replace(s2,',','')::float8, replace(gj,',','')::float8, notes from stg_nger;