-- OSM data centres with the ABS state of each point (spatial join, one state per point).
drop view if exists dc_au.vw_dc_state_geo cascade;
create or replace view dc_au.vw_dc_state_geo as 
with data_center as (
SELECT * 
FROM dc_au.tb_dc_geo), 

state as (SELECT id_state, geom, "STE_CODE21", "STE_NAME21", "CHG_FLAG21", "CHG_LBL21", "AUS_CODE21", "AUS_NAME21", "AREASQKM21", "LOCI_URI21"
FROM dc_au.tb_aussie_states_geo where "AUS_CODE21"='AUS'),

dc as (
select data_center.*,"STE_NAME21" as state_name from data_center left join state on st_dwithin(st_setsrid(data_center.geom,4326),st_setsrid(state.geom,4326),0.0001)),

double_check_inside_polygon as (


select row_number() over(partition by id_dc_location order by id_dc_location), * from dc)


select id_dc_location, id, "addr:housenumber", "addr:postcode", "addr:state", "addr:street", "addr:suburb",  building, 
"name", old_name, "operator", "operator:short", "operator:wikidata", "operator:wikipedia", "ref", "roof:levels", telecom,  "@geometry",st_x(geom) as long, st_y(geom) as lat,state_name
, geom from

double_check_inside_polygon where row_number=1;

comment on view dc_au.vw_dc_state_geo is 'OSM data centres with the ABS state of each point (spatial join, one state per point).';