-- materialized views
drop materialized view if exists dc_au.mvw_dc_state_geo;
create materialized view dc_au.mvw_dc_state_geo as select * from dc_au.vw_dc_state_geo;

drop materialized view if exists dc_au.mvw_site_emissions;
create materialized view dc_au.mvw_site_emissions as select * from dc_au.vw_site_emissions;

comment on materialized view dc_au.mvw_dc_state_geo is 'A materialized view from vw_dc_state_geo for QGIS. .';
comment on materialized view dc_au.mvw_site_emissions is 'A materialized view from vw_site_emissions to speed up my maps.'