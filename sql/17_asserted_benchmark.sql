CREATE OR REPLACE TABLE `arcip-fb471.arc5995.asserted_claims` AS
WITH pubs AS (
  SELECT publication_number, REGEXP_EXTRACT(publication_number, r'^US-0*(\d+)-B[12]$') AS digits,
    (SELECT text FROM UNNEST(claims_localized) WHERE language='en' LIMIT 1) AS claims_text
  FROM `patents-public-data.patents.publications`
  WHERE country_code='US' AND kind_code IN ('B1','B2')
),
joined AS (
  SELECT a.digits, a.industry, a.party_type, p.publication_number, p.claims_text
  FROM `arcip-fb471.arc5995.asserted` a
  JOIN pubs p ON p.digits = a.digits
  WHERE p.claims_text IS NOT NULL AND LENGTH(p.claims_text) > 50
)
SELECT digits, industry, party_type, publication_number,
  ARRAY(SELECT AS STRUCT c.num, c.words FROM UNNEST(`arcip-fb471.arc5995.parse_claims`(claims_text)) c WHERE c.indep) AS indep_claims
FROM joined
