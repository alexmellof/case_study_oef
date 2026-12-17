# Rebuild the dc_au schema (database dc_emissions) from data/raw. Run from the repo root in PowerShell:
#   $env:PGPASSWORD = Read-Host "Postgres password"   # never commit the password
#   .\load_raw.ps1 -db dc_emissions
# Requires PostgreSQL 17 + PostGIS and QGIS 3.40 (for ogr2ogr). Adjust the paths if your versions differ.
param([string]$db = "dc_emissions")
$psql    = "C:\Program Files\PostgreSQL\17\bin\psql.exe"
$qgis    = "C:\Program Files\QGIS 3.40.8"
if (-not (Test-Path data/raw/STE_2021_AUST_SHP_GDA2020/STE_2021_AUST_GDA2020.shx)) { throw "ABS shapefile not found: unzip the whole archive into data/raw/STE_2021_AUST_SHP_GDA2020 (link in data/SOURCES.md)" }
$ogr2ogr = "$qgis\bin\ogr2ogr.exe"
$pg      = "PG:host=localhost port=5432 dbname=$db user=postgres"
# ogr2ogr must use the PROJ/GDAL data of QGIS, not the one of PostgreSQL
$env:PROJ_LIB = "$qgis\share\proj"; $env:PROJ_DATA = "$qgis\share\proj"; $env:GDAL_DATA = "$qgis\apps\gdal\share\gdal"

function Invoke-Sql($file) { & $psql -h localhost -U postgres -d $db -v ON_ERROR_STOP=1 -q -f $file; if ($LASTEXITCODE -ne 0) { throw "failed: $file" } }

Invoke-Sql sql/00_schema.sql
Invoke-Sql sql/01_tb_company_emissions.sql
Invoke-Sql sql/01b_load_company_emissions.sql
Invoke-Sql sql/02_tb_ef_nger.sql
Invoke-Sql sql/02b_load_ef_nger.sql

# ABS states: download the zip (link in sql/03) and unzip into data/raw/STE_2021_AUST_SHP_GDA2020
& $ogr2ogr -f PostgreSQL $pg data/raw/STE_2021_AUST_SHP_GDA2020/STE_2021_AUST_GDA2020.shp -nln dc_au.tb_aussie_states_geo -overwrite -lco FID=id_state -lco GEOMETRY_NAME=geom -lco LAUNDER=NO -nlt MULTIPOLYGON -t_srs EPSG:4326 -sql "select * from STE_2021_AUST_GDA2020"
if ($LASTEXITCODE -ne 0) { throw "ogr2ogr failed: ABS states shapefile" }
Invoke-Sql sql/03_tb_aussie_states_geo.sql

# OSM data centres (file committed in data/raw, ODbL)
& $ogr2ogr -f PostgreSQL $pg data/raw/osm_data_centres_au.geojson -nln dc_au.tb_dc_geo -overwrite -lco FID=id_dc_location -lco GEOMETRY_NAME=geom -lco LAUNDER=NO -nlt POINT
Invoke-Sql sql/04_tb_dc_geo.sql

Invoke-Sql sql/05_vw_dc_state_geo.sql
Invoke-Sql sql/06_tb_dc_nger_de_para.sql
Invoke-Sql sql/06b_load_de_para.sql
Invoke-Sql sql/07_vw_company_state_share.sql
Invoke-Sql sql/08_vw_company_calculated_factor.sql
Invoke-Sql sql/09_vw_calc_factor_vs_induced_factor.sql
Invoke-Sql sql/10_vw_site_emissions.sql
Invoke-Sql sql/11_mvw_site_emissions.sql
Invoke-Sql sql/12_vw_state_emissions.sql
& $psql -h localhost -U postgres -d $db -f sql/99_checks.sql
