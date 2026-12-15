# How much do data centres emit? Australia, FY2024-25

**Answer:** According to my calculation, the 7 data centre operators that report under NGER used **3.1 TWh** of electricity in FY2024-25, equal to about **2.08 million tonnes of CO2-e** of Scope 2 (location-based), which refers to the electricity a data centre buys from the grid. New South Wales holds 55% of the emissions and Victoria 27%. My calculation is within 0.5% of the Scope 2 the companies themselves reported.

![Allocated Scope 2 per data centre, Australia FY2024-25](outputs/heatmap_scope2.png)

*Heatmap of Scope 2 allocated per data centre (illustrative: per-site values are an allocation of company-level NGER data, not measurements). Locations © OpenStreetMap contributors; basemap: Esri.*

## What was calculated
- **Activity data:** net energy consumed (GJ) that each company reports by law under NGER (Clean Energy Regulator), converted to MWh (GJ ÷ 3.6).
- **Emission factor:** the Scope 2 factor of each state (National Greenhouse Accounts Factors 2024, Table 1), which applies to NGER 2024-25.
- **Formula:** t CO2-e = MWh × factor (kg CO2-e/kWh).
- **Per data centre:** each company's energy was split across states by its number of data centres in each state (locations from OpenStreetMap), and then equally across its data centres. **This is an allocation, not a measurement.** Since I do not have the capacity of each data centre, I cannot use a better weighting for this approximation. With more time, the installed capacity of each facility could be found on the companies' websites and used to allocate more accurately.
- **Out of scope:** Scope 3 (equipment, construction) and water. Scope 1 (backup diesel generators) is reported separately.

## Results
| State | Data centres | GWh | t CO2-e | % |
|---|---:|---:|---:|---:|
| New South Wales | 30 | 1,724 | 1,137,682 | 54.7 |
| Victoria | 14 | 732 | 563,844 | 27.1 |
| Australian Capital Territory | 9 | 278 | 183,537 | 8.8 |
| Queensland | 5 | 140 | 99,268 | 4.8 |
| Western Australia | 3 | 107 | 54,601 | 2.6 |
| Northern Territory | 1 | 39 | 21,902 | 1.1 |
| South Australia | 3 | 80 | 18,440 | 0.9 |
| **Total** | **65** | **3,100** | **2,079,273** | **100** |

**Validation:** the calculated total (2,079,273 t) is 0.5% above what the companies reported (2,069,683 t). Per company, the calculated factor is within ±5% of the implied factor (reported Scope 2 ÷ MWh), except for HMC Digital (−14%), explained in `docs/methodology.md`.

**Coverage:** AEMO estimates about 4 TWh for all data centres in the NEM (the east and south coast grid, without WA and NT). Without WA and NT, my total is about 2.95 TWh, i.e. ~74% of that estimate. This is a limitation of the method: it misses operators below the NGER reporting thresholds (50 kt CO2-e or 200 TJ per corporate group) and data centres owned by companies for their own use.

**Map:** `outputs/heatmap_scope2.png` is a heatmap and shows that emissions are concentrated in Sydney and Melbourne. The per-site pattern should be read with care because of the allocation limitation described above.

## How to run
Requirements: PostgreSQL 17 + PostGIS 3.5 and QGIS 3.40 (uses the ogr2ogr from QGIS).
1. Download the ABS states shapefile (GDA2020, link in `data/SOURCES.md`) and unzip the whole archive (.shp, .shx, .dbf, .prj) into `data/raw/STE_2021_AUST_SHP_GDA2020/`.
2. Create an empty database named `dc_emissions` (the first script enables PostGIS). In PowerShell:
   ```powershell
   & "C:\Program Files\PostgreSQL\17\bin\createdb.exe" -U postgres dc_emissions
   ```
3. From the repository folder, store your database password for this session (type it when asked):
   ```powershell
   $env:PGPASSWORD = Read-Host "Postgres password"
   ```
4. In the same folder, run:
   ```powershell
   .\load_raw.ps1 -db dc_emissions
   ```

The last script (`sql/99_checks.sql`) prints the checks and the totals by company.

Without PostgreSQL: open `outputs/dc_scope2_au.gpkg` in QGIS. The heatmap style is included.

## Repository map
- `sql/`: numbered scripts, run in order (tables, mapping, calculation and validation views)
- `data/raw/`: original sources
- `data/de_para.csv`: mapping between OSM data centres and NGER companies
- `outputs/`: state totals, heatmap and GeoPackage
- `docs/`: methodology, sources, scope decision, AI workflow and reflection
- `ai/transcripts/`: the AI conversations

## Sources and licences
NGER 2024-25 (Clean Energy Regulator) · NGA Factors 2024 (DCCEEW) · State boundaries: ABS ASGS Ed. 3 (CC BY 4.0) · Data centre locations © OpenStreetMap contributors (ODbL). `outputs/dc_scope2_au.gpkg` contains data derived from OpenStreetMap, available under the ODbL · Basemap: Esri.
