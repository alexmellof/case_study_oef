# Reflection

## Scope decision
The main reason I chose Australia is that NGER gives mandatory (by law), company-level energy and Scope 2 data, which allows both a calculation and a validation against reported values.
Ireland has measured national consumption, but no company-level data as far as I could find. For Brazil, I searched deeply for data centre information, but only 28 of 352 sites disclose their power in the Instituto Lovelace map, so a result would rest mostly on assumptions. That is why I chose Australia instead of Brazil. Details in ai/transcripts/01_scope_decision.md.

## What worked
- The calculation matches the companies' reported Scope 2 within 0.5%.
- One commit per file and a rebuild script that recreates everything from data/raw. The Git history shows how much time I spent on each task.

## Trade-offs
- Assumption of equal weight per data centre: simple and transparent, but it misallocates when sites have very different sizes (HMC Digital, −14%).
- Only operators that report under NGER are covered.

## What I would not publish yet
- The per data centre values: they are an allocation, not a measurement.

## With more time
- Installed capacity (MW) of each site to weight the allocation.
- Operating status of each site in FY2024-25.
- Three NGER companies with a data centre profile and no OSM location (A.C.N. 085 239 998, IX Infrastructure, AR Holdco: 373,589 t, 0.69 TWh).
- NGER time series to show the trend and to find facilities that are under construction.