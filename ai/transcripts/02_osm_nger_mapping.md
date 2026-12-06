# Transcript 02 — OSM to NGER mapping (rehearsal)

- **Date:** 2026-12-06 (preparation, before the timed 4-hour session)
- **Participants:** Alex (candidate) and Claude (AI assistant, Claude Code desktop app)
- **Language:** the conversation was held in Portuguese. This is an English translation of both sides. Technical terms that were already in English are kept as written. The assistant's mistakes and the user's corrections are kept.
- **Purpose:** evidence of how the mapping between OpenStreetMap data centre operators and NGER 2024-25 reporting corporations was built, and how it ended up as a table in PostgreSQL. This was done in a **practice (rehearsal) folder**, not in the case study repository.
- **Personal data removed:** the database password, the database user name, and the local Windows user name in file paths (replaced by `<user>`). Nothing else was cut from the content of the conversation.
- **Tool actions:** where the assistant read files, ran scripts or queried the database, a short bracketed note says so. Long tool outputs (full CSV contents, query results) are summarised, not reproduced. No web searches were made; ownership facts come from the assistant's general knowledge and are flagged with a confidence level and a "to verify" source.

---

## Turn 1 — Alex

> `C:\Users\<user>\Projetos\oef-ensaio-australia`
>
> You will help me build a matching table (de-para) between two datasets, for a case study on data centre emissions (Australia, financial year 2024-25).
>
> LIST A – OpenStreetMap data centres (`operator` tag + number of sites):
> `<<paste List A here>>`
>
> LIST B – Companies registered in NGER 2024-25 ("Organisation name", legal names):
> `<<paste List B here>>`
>
> I already made the lists with the unique values in company_data_center_correlation.xlsx. Now I need a mapping from sheet 0 to sheet 1.
>
> TASK
> For each value of LIST A, find the matching company in LIST B, if it exists.
>
> RULES
> 1. Match by corporate control, not by name similarity. Trading brands often have a different name from the legal entity that reports (e.g. a brand owned by a listed group or by a fund). If the brand belongs to a parent that reports under another name, link it to the parent.
> 2. Several OSM operators may match the same NGER company (spelling variants, brands of the same group). Make that explicit.
> 3. If there is no match, write "NÃO ESTÁ NO NGER" (NOT IN NGER) and give the most likely reason: (a) below the NGER corporate thresholds (50 kt CO2-e or 200 TJ); (b) reports under a parent whose name is not obvious; (c) not a data centre operator (enterprise or government in-house data centre, telecom PoP).
> 4. Never use emission or energy numbers to decide a match. Use only evidence of corporate control.
> 5. Classify the business of each OSM operator: pure-play data centre operator / hyperscaler / telecom / enterprise or government in-house data centre / other.
> 6. Do not invent facts. If you are unsure who the owner is, say so and lower the confidence. State the public source I should check (company website, annual report, ASX announcement, ABN Lookup).
>
> OUTPUT
> A CSV (comma-separated, with header, one row per LIST A value) with the columns: `operator_osm,n_sites,nome_nger,tipo_negocio,evidencia,confianca,verificar`
> - confianca: high / medium / low
> - verificar: what I need to confirm and where (URL or type of document)
>
> After the CSV, list separately:
> - Companies in LIST B that look like data centre operators but have NO point in LIST A (candidates that may be missing from the map).

## Turn 1 — Claude

*[Tool action: the assistant read the workbook. Sheet `data_center` had 130 OSM points (name, operator, state). Sheet `australian_companys` had 200 organisation names. It also searched for the original NGER file (not found) and read the case study design notes, file 09, which list the NGER names of the main operators.]*

*[Interim message: "I found a problem with List B before building the table. I will explain and then save the CSV."]*

*[Tool action: the assistant wrote a Python script and saved `de_para_osm_nger.csv` in the rehearsal folder: 36 operator values, 130 points. Full content not reproduced here.]*

The CSV is in `de_para_osm_nger.csv`, one row per List A value: 36 operators, 130 points.

### The problem: List B is incomplete

**No OSM operator has a match in List B.** The cause is the list, not OSM:

- List B has only 200 rows: miners, energy companies, cement makers, airlines and transport companies. It looks like a cut of the 200 largest, not the whole NGER.
- Companies that you yourself noted as present in NGER in file 09 are missing: NEXTDC LIMITED, AIRTRUNK AUSTRALIA HOLDING, CDC GROUP HOLDINGS, EQUINIX AUSTRALIA, Telstra, TPG and others.
- One row is repeated: "C S ENERGY LIMITED and IG POWER HOLDINGS LIMITED". So the list is not only unique values either.

So, where I knew the parent company, I filled `nome_nger` with the name in file 09. In all those rows, the `verificar` column asks you to confirm it in the full CER CSV. The "NOT IN NGER" rows are also provisional until you check the full file.

### Mapping summary

- **High-confidence matches (name in file 09 and clear owner):** NextDC, AirTrunk, Equinix, TPG Telecom Limited, and CDC together with Canberra Data Centres.
- **Several operators for the same company:** CDC and Canberra Data Centres → CDC GROUP HOLDINGS PTY LTD; TPG Telecom Limited and TransACT → TPG TELECOM LIMITED; Leading Edge Data Centre and Leading Edge Data Centres are the same company; Macquarie Data Centres and Macquarie Telecom Group are the same group (Macquarie Technology Group).
- **Medium or low confidence:** DigiCo → HMC DIGITAL INFRASTRUCTURE LTD (I believe it is the same company, but I am not sure); Digital Realty → DIGITAL AUSTRALIA INVESTMENT MANAGEMENT (the name suggests it, but I have no evidence of corporate control); Amazon Web Services → AMAZON CORPORATE SERVICES (this entity may include offices and warehouses).
- **Out because they are not data centre operators (reason c):** ANZ, ASX, Department of Defence (federal departments do not report under NGER), VicTrack and the two submarine cable stations (Southern Cross and SUBCO).
- **Microsoft:** does not report as a data centre owner. It leases space from operators, and the consumption goes into the landlord's Scope 2.
- **`(vazio)` (empty), 23 points without the operator tag:** the `name` field gives clues: TPG/AAPT (3), Vocus (2), Fujitsu (3), Optus, Verizon, Datacom, DXC, Micron21, Powertel (2), Pawsey and others. It is worth assigning the operator from the name before grouping.

I do not know who owns several small operators: DC Alliance, DCI, Cloud Carrier, Australian Data Centres, Interactive and Firmus. I marked them all low confidence and pointed to ABN Lookup or the company website.

### List B companies that look like data centre operators without a point on the map

**None.** None of the 200 List B companies is a data centre operator. Some have in-house data centres, like Woolworths, Coles, Wesfarmers and Australia Post, but that does not make them operators. This list will only make sense after rebuilding List B from the full CSV. Then it is worth looking for names like Global Switch, NTT, Vantage, iseek, Macquarie Technology and Vocus.

*[Closing question shown by the app: "Should I rebuild List B from the full NGER CSV?"]*

---

## Turn 2 — Alex

> I changed list B... can you redo it

## Turn 2 — Claude

*[Tool action: the assistant re-read the workbook. List B now had 400 rows, with the same duplicate row. It searched the names for data centre, cloud and telecom terms and printed the 200 new rows.]*

*[Tool action: the assistant updated the script and regenerated the CSV. The script now asserts that every matched name exists exactly in List B.]*

I redid `de_para_osm_nger.csv`. The new List B has 400 companies and now includes the data centre operators. The script checks that every name in the `nome_nger` column exists exactly in List B.

### What changed

| NGER company | OSM operators | Sites | Confidence |
|---|---|---|---|
| CDC GROUP HOLDINGS PTY LTD | CDC + Canberra Data Centres | 16 | high |
| EQUINIX AUSTRALIA PTY LIMITED | Equinix | 15 | high |
| NEXTDC LIMITED | NextDC | 14 | high |
| HMC DIGITAL INFRASTRUCTURE LTD | DigiCo | 6 | medium |
| AIRTRUNK AUSTRALIA HOLDING PTY LTD | AirTrunk | 4 | high |
| DIGITAL AUSTRALIA INVESTMENT MANAGEMENT PTY LIMITED | Digital Realty | 4 | **low** |
| TELSTRA GROUP LIMITED | Telstra | 4 | high |
| AMAZON CORPORATE SERVICES PTY LTD | Amazon Web Services | 2 | medium |
| TPG TELECOM LIMITED | TPG Telecom Limited + TransACT | 2 | high / medium |
| ANZ GROUP HOLDINGS LIMITED | ANZ | 1 | high |
| FUJITSU AUSTRALIA LTD | Fujitsu | 1 | high |

- **Linked, but outside the study boundary:** ANZ and Fujitsu have in-house data centres or mix consumption with services. Telstra and TPG are telecoms. The match is right, but these companies are not added to the total.
- **Still not in List B:** Macquarie Technology (Macquarie Data Centres and Macquarie Telecom Group), Vocus, Stack, Iron Mountain, DCI, Microsoft and the small operators. The reason for each is in the `evidencia` column.
- **61 of the 130 points** have no NGER company. Of these, 23 have no `operator` tag. From the `name` field, some of them do have a match: TPG/AAPT (3) → TPG TELECOM LIMITED; Fujitsu (3) → FUJITSU AUSTRALIA LTD; Optus → SINGAPORE TELECOM AUSTRALIA INVESTMENTS PTY LIMITED; Pawsey → maybe COMMONWEALTH SCIENTIFIC AND INDUSTRIAL RESEARCH ORGANISATION, low confidence. It is worth filling the `operator` of these points before grouping.

### List B companies that look like data centres or telecoms without a point on the map

- **SINGAPORE TELECOM AUSTRALIA INVESTMENTS PTY LIMITED (Optus):** appears only in one point without `operator`. Telecom, outside the boundary.
- **NBN CO LIMITED:** telecom (national broadband network). Not on the map, which is expected.
- **Names that do not make clear what the company does.** I do not know who owns them; check in ABN Lookup: IX INFRASTRUCTURE PTY LTD, FREQUENCY INFRASTRUCTURE AUSTRALIA HOLDINGS PTY LTD, AR HOLDCO PTY LTD, PFG TOPCO1 PTY LIMITED, A.C.N. 085 239 998 PTY LTD. One of them may be the holding company of Vocus or of another operator.

The row "C S ENERGY LIMITED and IG POWER HOLDINGS LIMITED" still appears twice in List B. That does not affect the mapping.

---

## Turn 3 — Alex

> fill in the operator of the empty points from the name and put the table in English

## Turn 3 — Claude

*[Tool action: the assistant wrote a new script, `depara_en.py`, with an explicit name → operator rule for each unnamed-operator point, and regenerated the mapping in English. It also wrote a per-point file with the filled operator.]*

I filled in the operator of the empty points from the name and rewrote the mapping table in English. It now has 47 operators and 130 points. The script checks that every `nger_name` exists exactly in List B.

### Files

- `de_para_osm_nger.csv`: the mapping, all in English. Columns are now `operator_osm, n_sites, nger_name, business_type, evidence, confidence, to_verify`. Rows without a match say `NOT IN NGER`, with reason (a), (b) or (c) written in full.
- `data_centres_operator_filled.csv`: the 130 points, with two new columns: `operator_filled`, and `operator_source` = `osm_tag` (107), `filled_from_name` (20) or `unknown` (3, no name and no operator).

I did not touch your xlsx. The original `operator` column is still there; the filling is kept separately in `operator_filled`.

### How I filled the 20 points

- **Added to existing operators:** Fujitsu (+3), TPG Telecom Limited (+2), Vocus (+2) and Verizon (+1). The `evidence` column of those rows says how many sites came from the name.
- **New operators with an NGER match:** AAPT and Powertel → TPG TELECOM LIMITED (medium; AAPT belongs to TPG, and Powertel was bought by AAPT, as far as I know); Optus → SINGAPORE TELECOM AUSTRALIA INVESTMENTS PTY LIMITED (medium).
- **New operators without a match:** Datacom, DXC Technology, DXN, Micron21, Pawsey, Payam Data Recovery, Securiton and Simtronic. Payam is a data recovery service, not a data centre. Pawsey is a research centre; CSIRO is in List B, but I do not know if Pawsey's consumption is reported by CSIRO, so I left it at low confidence.

### Result by NGER company

| NGER company | Sites |
|---|---|
| CDC GROUP HOLDINGS PTY LTD | 16 |
| EQUINIX AUSTRALIA PTY LIMITED | 15 |
| NEXTDC LIMITED | 14 |
| TPG TELECOM LIMITED | 7 |
| HMC DIGITAL INFRASTRUCTURE LTD | 6 |
| AIRTRUNK AUSTRALIA HOLDING PTY LTD | 4 |
| DIGITAL AUSTRALIA INVESTMENT MANAGEMENT PTY LIMITED | 4 |
| FUJITSU AUSTRALIA LTD | 4 |
| TELSTRA GROUP LIMITED | 4 |
| AMAZON CORPORATE SERVICES PTY LTD | 2 |
| ANZ GROUP HOLDINGS LIMITED | 1 |
| SINGAPORE TELECOM AUSTRALIA INVESTMENTS PTY LIMITED | 1 |
| NOT IN NGER | 52 |

Some of these companies have a match but are outside the study boundary: TPG, Telstra, Optus, Fujitsu and ANZ. The reason is in the `evidence` column.

The script that generates both files is in a temporary folder. If you want to keep it in the project, I can copy it there.

---

## Turn 4 — Alex

> I just want one table with the mapping... is that possible? OSM data centre name vs NGER data centre name and then a final?

## Turn 4 — Claude

*[Tool action: the assistant joined the per-point file with the mapping and saved `de_para_final.csv`.]*

Yes. I generated `de_para_final.csv` with one row per OSM data centre (130 rows) and only three columns:

| osm_data_centre | nger_name | final |
|---|---|---|
| Equinix ME1 | EQUINIX AUSTRALIA PTY LIMITED | IN |
| DigiCo ADL1 | HMC DIGITAL INFRASTRUCTURE LTD | IN (confirm owner) |
| Telstra Clayton Data Centre | TELSTRA GROUP LIMITED | OUT (not a data centre operator) |
| LEDC - DBO1 - Dubbo | NOT IN NGER | OUT (not in NGER) |

The `final` column has four values:

- **IN (51 sites):** CDC, Equinix, NextDC, AirTrunk and Amazon.
- **IN (confirm owner) (10 sites):** DigiCo and Digital Realty. The NGER company still needs to be confirmed.
- **OUT (not a data centre operator) (17 sites):** the company is in NGER, but it is a telecom or has an in-house data centre: Telstra, TPG, Optus, Fujitsu and ANZ.
- **OUT (not in NGER) (52 sites):** no match found in List B.

The 3 points without a name appear as "(no name, state)".

If by "a final" you meant something else, for example a total row at the end of the table, tell me and I will adjust it.

---

## Turn 5 — Alex

> I still don't understand your spreadsheet. Go into the aussie_dc schema in PostgreSQL localhost:5432 *[credentials removed]* and see what I have there. I ran a `SELECT distinct "organisation name" FROM aussie_dc.tb_company_emissions;` and another `SELECT id_ef, abrevitaion, "location", scp_2_ef FROM aussie_dc.tb_ef_nger;` for you to build me a mapping. Build the table and put it straight into my database as tb_ something to relate them. Put a comment on the table explaining what was done, and say that it was done using AI.

## Turn 5 — Claude

*[Tool action: the assistant located the PostgreSQL 17 client, found the `aussie_dc` schema in the `postgres` database and listed its tables, columns, primary keys and existing comments: `tb_dc_geo` (OSM points), `vw_dc_state_geo` (points with state, via a spatial join to `tb_aussie_states_geo`), `tb_company_emissions` (400 NGER rows, one duplicated name) and `tb_ef_nger` (11 state emission factors).]*

*[Interim message: "I found the aussie_dc schema in the postgres database. Now I will look at the table data to design the link."]*

*[Tool action: the assistant listed all 146 data centres in the view. The database had 146 points, not the 130 of the spreadsheet, with some OSM duplicates (the same name twice). It looked up the `id_company_emissions` of the candidate companies.]*

*[Tool action: the assistant wrote `load_de_para_db.py` (reusing the rules of the English mapping, plus one new case: a point with only the OSM `owner` tag = Stockland), saved a copy in the rehearsal folder and ran it. It created and loaded `aussie_dc.tb_dc_nger_de_para` with 146 rows, foreign keys, and table and column comments.]*

*[Interim message: "The table has been created and loaded in the database, with 146 rows. Now I will check the result with queries."]*

*[Tool action: check queries: counts by status, by company, by operator source and by emission factor, and a check that every stored organisation name matches the referenced company row (0 mismatches).]*

I created the table **`aussie_dc.tb_dc_nger_de_para`** in the `postgres` database (localhost:5432). It has one row per data centre of `vw_dc_state_geo`, 146 in total. Ignore the CSVs I made before: they came from the xlsx, which had only 130 points.

### How the table links your tables

```
tb_dc_geo (id_dc_location) ──┐
                             ├── tb_dc_nger_de_para ──► tb_company_emissions (id_company_emissions)
                             │                     └──► tb_ef_nger (id_ef)
```

| Column | What it is |
|---|---|
| `id_dc_location` | primary key and FK to `tb_dc_geo` |
| `dc_name_osm`, `operator_osm` | name and operator as they came from OSM |
| `operator_filled`, `operator_source` | operator used in the mapping. When the tag is empty, I filled it from the name (21 points) or from the `owner` tag (1 point, Stockland). 4 points were left without name and operator. |
| `id_company_emissions`, `organisation_name` | NGER company. NULL when I did not find the company. |
| `business_type`, `match_confidence`, `evidence`, `to_verify` | why it was linked and what you need to check |
| `study_status` | IN / IN - confirm owner / OUT - not a data centre operator / OUT - not in NGER |
| `id_ef` | Scope 2 factor of the state. NSW and ACT use factor 1; WA uses 5 (0.51) and NT uses 9 (0.56). |

The table comment explains the rules and says the mapping was made with AI (Claude) and needs to be checked. Each column also has a comment.

### Result

| NGER company | Status | Data centres |
|---|---|---|
| CDC GROUP HOLDINGS | IN | 16 |
| EQUINIX AUSTRALIA | IN | 16 |
| NEXTDC LIMITED | IN | 14 |
| AIRTRUNK AUSTRALIA HOLDING | IN | 7 |
| AMAZON CORPORATE SERVICES | IN | 7 |
| HMC DIGITAL INFRASTRUCTURE (DigiCo) | IN - confirm owner | 7 |
| DIGITAL AUSTRALIA INV. MGMT (Digital Realty) | IN - confirm owner | 4 |
| TPG, Fujitsu, Telstra, ANZ, Singtel/Optus | OUT - not data centre operators | 20 |
| (no NGER company) | OUT - not in NGER | 55 |

**Repeated points in OSM:** some data centres appear more than once with the same name. For example, "AWS Asia Pacific (Sydney)" appears 5 times. So count data centres by `id_company_emissions` and do not add up points as if they were different buildings.

To use it:

```sql
select d.dc_name_osm, d.organisation_name, d.study_status, e.scp_2_ef
from aussie_dc.tb_dc_nger_de_para d
join aussie_dc.tb_ef_nger e using (id_ef)
where d.study_status like 'IN%';
```

The script that creates and loads the table is `load_de_para_db.py`. To run it again, set the password in the `PGPASSWORD` environment variable first. *[The command shown in the conversation contained the password; removed here.]*

---

## Turn 6 — Alex

> Transcribe our conversation into English, remove the personal data (passwords, for example) and save it in the folder `C:\Users\<user>\Projetos\case_study_oef\ai\transcripts`

## Turn 6 — Claude

*[Tool action: the assistant read the existing transcript 01 to follow the same format, then wrote this file. Nothing was committed.]*
