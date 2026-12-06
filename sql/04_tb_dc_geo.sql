-- tb_dc_geo (imported with QGIS DB Manager, SRID 4326)
-- Source: OpenStreetMap contributors (ODbL), exported from overpass-turbo.eu on 2026-12-06

comment on table dc_au.tb_dc_geo is 'Geolocation of datacenters in Australia according to OSM
Address: https://overpass-turbo.eu/
Script:
 [out:json][timeout:180];
area["ISO3166-1"="AU"][admin_level=2]->.au;
(
  nwr["telecom"="data_center"](area.au);
  nwr["building"="data_center"](area.au);
);
out center tags;';