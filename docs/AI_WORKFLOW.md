# AI workflow

## Setup
- AI assistant: Claude (Claude Code, desktop app), used as reviewer. Helped me with github also.
- Local tools: PostgreSQL 17 + PostGIS 3.5, DBeaver, QGIS 3.40, Git and GitHub CLI.
- I scripted, typed and ran every command and SQL script myself, and checked each result before committing.

## Before the timed session
- Scope decision (why Australia, and why not Brazil or Ireland): transcript `ai/transcripts/01_scope_decision.md`.
- Feasibility test of the OSM to NGER mapping with AI: transcript `ai/transcripts/02_osm_nger_mapping.md`. The reviewed mapping is `data/de_para.csv`. I did it before starting because it would be a bottleneck of the whole process

## What the AI did and what I checked
| Step | AI role | My check |
|---|---|---|
| Scope decision | Challenged my choice (transcript 01) | I wrote the decision |
| OSM to NGER mapping | Drafted the mapping (transcript 02) | I reviewed the medium/low matches and grouped buildings of the same facility (is_considered, merged_into) |
| SQL views | Reviewed my views and adapted them to the new database (e.g. removed a column the QGIS import did not create); tested them before I ran them | I ran each view and checked it: shares sum to 1, no NULL factor, allocated MWh equals NGER MWh |
| load_raw.ps1 and 99_checks.sql | Written with AI help | Run on an empty database: 65 sites, 2,079,273 t |
| Documentation | Translated my Portuguese drafts into English and corrected facts (e.g. NGER thresholds) | I wrote the drafts and kept my decisions in my words |
| Commit messages | Suggested a format | I wrote or edited the messages |

## Examples of AI suggestions I did not accept as given
- The AI first quoted emission factor values that did not match the 2024 edition; I checked them against the official NGA workbook (Table 1).
- The AI suggested a data source whose terms forbid copying the data; I did not use it.