# Methodology

## Question and boundary
The question is: how much do data centres emit? I used data centres in Australia, where I have data from the operators that report under NGER, for the fiscal year 2024-25.
- I matched 7 data centre operators found in NGER that also have locations in OpenStreetMap (AirTrunk, Amazon, CDC, DAIM, Equinix, HMC Digital, NEXTDC).
- Telecoms and companies' own (in-house) data centres were left out, because NGER does not separate the energy of their data centres from the rest of their business. Operators below the NGER reporting thresholds (50 kt CO2-e or 200 TJ per corporate group) are also not covered.
- Scope 2 location-based: electricity bought from the grid × the average grid factor of the state. Scope 1 and Scope 3 are out of scope.

## Calculation
1. Energy per company: MWh = GJ ÷ 3.6 (net energy consumed, reported under NGER).
2. Split by state: share of each state = company's data centres in the state ÷ company's total data centres.
3. Split by data centre: the state energy is divided equally among the company's data centres in that state.
4. Emissions: t CO2-e = MWh × state factor (kg CO2-e/kWh). ACT uses the NSW factor (same grid and same row in Table 1).

## Inputs
| Input | Source | Use |
|---|---|---|
| Energy and reported Scope 2 per company | NGER 2024-25 (CER) | Activity data and validation |
| Scope 2 factors by state | NGA Factors 2024, Table 1 (DCCEEW) | Emission factor |
| Data centre locations | OpenStreetMap (Overpass, 146 elements) | Split by state and by data centre |
| State boundaries | ABS ASGS Ed. 3, STE 2021 | Spatial join |
| Estimated total consumption | AEMO, Aug 2025 (~4 TWh, NEM only) | Coverage |

The mapping between OSM data centres and NGER companies (`data/de_para.csv`) was drafted with AI and reviewed by me. Buildings of the same data centre were grouped (6 cases, columns is_considered and merged_into): 71 buildings became 65 data centres.

## Validation
- Total: 2,079,273 t calculated vs 2,069,683 t reported (+0.5%).
- Per company, calculated factor vs implied factor (reported Scope 2 ÷ MWh): all within ±5%, except HMC Digital (−14%). This needs further investigation, which did not fit in the time available.
- The implied factor is used only to check the location assumption, never to choose it.

## Limitations
- Per data centre values are an allocation, not a measurement: without the capacity of each facility, all of them weigh the same.
- Operating status was not checked: sites under construction in 2024-25 may be included.
- There may be NGER companies with a data centre profile that have no location in OSM and were left out.
- All net energy was treated as electricity (it includes a little diesel).
- Data are annual, not hourly.
- Coverage is ~74% of AEMO's estimate for the NEM.