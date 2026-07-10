-- NOTE: company literals for descriptor-labeled companies are withheld to
-- preserve the report's anonymization; named literals correspond to patents
-- named as examples in the published report.
WITH ic AS (
  SELECT p.publication_number, p.canonical_company, p.sector, c.num claim_num, c.words,
         REGEXP_REPLACE(c.text, r'\s+',' ') AS claim_text,
         `arcip-fb471.arc5995.claim_flags`(c.text) AS f
  FROM `arcip-fb471.arc5995.parsed` p, UNNEST(p.claims) c
  WHERE c.indep AND p.canonical_company IS NOT NULL
)
SELECT detector, publication_number, canonical_company AS company, claim_num, words, claim_text FROM (
  SELECT 'closed' detector, publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (ORDER BY words DESC) rn FROM ic WHERE f.closed
  UNION ALL SELECT 'ipxl', publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (PARTITION BY canonical_company ORDER BY words) FROM ic WHERE f.ipxl AND canonical_company IN ('Snap','Amazon','Apple' /* + one consumer bank, name withheld */)
  UNION ALL SELECT 'whereby', publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (ORDER BY words) FROM ic WHERE f.whereby AND canonical_company='<telecom equipment maker - name withheld>'
  UNION ALL SELECT 'brand', publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (ORDER BY words) FROM ic WHERE f.brand
  UNION ALL SELECT 'adapted', publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (ORDER BY words) FROM ic WHERE f.adapted AND canonical_company='<surgical robotics maker - name withheld>'
  UNION ALL SELECT 'longclaim', publication_number, canonical_company, claim_num, words, claim_text,
         ROW_NUMBER() OVER (PARTITION BY canonical_company ORDER BY words DESC) FROM ic WHERE canonical_company IN ('Bank of America','Visa' /* + one enterprise software maker, name withheld */) AND words>311
) WHERE rn <= 2
ORDER BY detector, company
