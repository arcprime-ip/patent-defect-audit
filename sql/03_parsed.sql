CREATE OR REPLACE TABLE `arcip-fb471.arc5995.parsed`
CLUSTER BY sector, canonical_company AS
SELECT
  publication_number, grant_date, grant_year, art_unit, assignee_raw,
  cpc_first, cpc_section, cpc_subclass, examiner_primary, canonical_company, sector,
  claims_charlen,
  `arcip-fb471.arc5995.parse_claims`(claims_text) AS claims
FROM `arcip-fb471.arc5995.corpus`
