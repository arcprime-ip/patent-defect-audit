CREATE OR REPLACE TABLE `arcip-fb471.arc5995.samples` AS
WITH ic AS (  -- one row per independent claim with its flags
  SELECT p.publication_number, p.canonical_company, p.sector, c.num AS claim_num, c.text AS claim_text, c.words,
         `arcip-fb471.arc5995.claim_flags`(c.text) AS f
  FROM `arcip-fb471.arc5995.parsed` p, UNNEST(p.claims) c
  WHERE c.indep
),
long_form AS (
  SELECT 'closed' AS detector, publication_number, claim_num, claim_text FROM ic WHERE f.closed
  UNION ALL SELECT 'ipxl', publication_number, claim_num, claim_text FROM ic WHERE f.ipxl
  UNION ALL SELECT 'negative', publication_number, claim_num, claim_text FROM ic WHERE f.negative
  UNION ALL SELECT 'exemplary', publication_number, claim_num, claim_text FROM ic WHERE f.exemplary
  UNION ALL SELECT 'whereby', publication_number, claim_num, claim_text FROM ic WHERE f.whereby
  UNION ALL SELECT 'adapted', publication_number, claim_num, claim_text FROM ic WHERE f.adapted
  UNION ALL SELECT 'brand', publication_number, claim_num, claim_text FROM ic WHERE f.brand
)
SELECT * FROM long_form
QUALIFY ROW_NUMBER() OVER (PARTITION BY detector ORDER BY FARM_FINGERPRINT(CONCAT(publication_number,'|',CAST(claim_num AS STRING)))) <= 120
