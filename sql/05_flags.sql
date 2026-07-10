CREATE OR REPLACE TABLE `arcip-fb471.arc5995.flags`
CLUSTER BY sector, canonical_company AS
SELECT
  p.publication_number, p.grant_date, p.grant_year, p.art_unit, p.assignee_raw,
  p.cpc_first, p.cpc_section, p.cpc_subclass, p.canonical_company, p.sector,
  (SELECT MIN(c.words) FROM UNNEST(p.claims) c WHERE c.indep) AS broadest_words,
  (SELECT COUNT(1) FROM UNNEST(p.claims) c WHERE c.indep) AS n_indep,
  ARRAY_LENGTH(p.claims) AS n_claims,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).closed)   FROM UNNEST(p.claims) c WHERE c.indep) AS has_closed,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).exemplary) FROM UNNEST(p.claims) c WHERE c.indep) AS has_exemplary,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).whereby)  FROM UNNEST(p.claims) c WHERE c.indep) AS has_whereby,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).adapted)  FROM UNNEST(p.claims) c WHERE c.indep) AS has_adapted,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).negative) FROM UNNEST(p.claims) c WHERE c.indep) AS has_negative,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).brand)    FROM UNNEST(p.claims) c WHERE c.indep) AS has_brand,
  (SELECT LOGICAL_OR(`arcip-fb471.arc5995.claim_flags`(c.text).ipxl)     FROM UNNEST(p.claims) c WHERE c.indep) AS has_ipxl
FROM `arcip-fb471.arc5995.parsed` p
