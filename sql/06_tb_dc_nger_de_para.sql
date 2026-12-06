-- tb_dc_nger_de_para: mapping OSM data centre -> NGER corporation + state factor
-- Built with AI assistance in a separate conversation (see docs/AI_WORKFLOW.md), checked by me. Raw file: data/de_para.csv (means from_to in english)

drop table if exists dc_au.tb_dc_nger_de_para cascade;

create table dc_au.tb_dc_nger_de_para (
id_dc_location int primary key references dc_au.tb_dc_geo(id_dc_location),
osm_id varchar,
dc_name_osm varchar,
operator_osm varchar,
operator_filled varchar,
operator_source varchar,
id_company_emissions int references dc_au.tb_company_emissions(id_company_emissions),
organisation_name varchar,
business_type varchar,
match_confidence varchar check (match_confidence in ('high','medium','low')),
study_status varchar not null,
id_ef int references dc_au.tb_ef_nger(id_ef),
evidence varchar,
to_verify varchar,
is_considered boolean not null default true,
merged_into int references dc_au.tb_dc_nger_de_para(id_dc_location));