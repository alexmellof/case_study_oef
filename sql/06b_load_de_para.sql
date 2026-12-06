\copy dc_au.tb_dc_nger_de_para (id_dc_location, osm_id, dc_name_osm, operator_osm, operator_filled, operator_source, organisation_name, business_type, match_confidence, study_status, id_ef, evidence, to_verify, is_considered, merged_into) from 'data/de_para.csv' with (format csv, header true)

-- id of the NGER corporation by name (ids depend on the load order, names do not)
update dc_au.tb_dc_nger_de_para a set id_company_emissions = b.id_company_emissions
from dc_au.tb_company_emissions b where a.organisation_name = b."organisation name";