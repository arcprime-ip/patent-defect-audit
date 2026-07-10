CREATE OR REPLACE TABLE `arcip-fb471.arc5995.method_claims` AS
SELECT p.publication_number, p.canonical_company, p.sector, c.num AS claim_num, c.words,
       REGEXP_REPLACE(c.text, r'\s+', ' ') AS claim_text
FROM `arcip-fb471.arc5995.parsed` p, UNNEST(p.claims) c
WHERE c.indep
  AND REGEXP_CONTAINS(LOWER(c.text), r'^\s*(a |an |the )?(computer[- ]?implemented |computerized |machine[- ]?implemented |computer )?(method|process)\b')
