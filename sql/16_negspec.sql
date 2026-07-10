CREATE OR REPLACE TABLE `arcip-fb471.arc5995.negspec` AS
WITH clean_neg AS (
  SELECT f.publication_number, f.canonical_company, f.sector
  FROM `arcip-fb471.arc5995.flags` f
  JOIN `arcip-fb471.arc5995.cpcflags` c USING(publication_number)
  WHERE f.has_negative AND NOT c.has_C_anywhere AND NOT c.materials_subclass
),
claims AS (
  SELECT p.publication_number,
    STRING_AGG(c.text, '\n---\n') AS neg_claims
  FROM `arcip-fb471.arc5995.parsed` p, UNNEST(p.claims) c
  JOIN clean_neg USING(publication_number)
  WHERE c.indep AND `arcip-fb471.arc5995.claim_flags`(c.text).negative
  GROUP BY 1
),
specs AS (
  SELECT pub.publication_number,
    (SELECT text FROM UNNEST(pub.description_localized) WHERE language='en' LIMIT 1) AS spec
  FROM `patents-public-data.patents.publications` pub
  JOIN clean_neg cn ON cn.publication_number = pub.publication_number
)
SELECT cn.publication_number, cn.canonical_company, cn.sector,
  `arcip-fb471.arc5995.neg_support`(cl.neg_claims, sp.spec) AS findings,
  sp.spec IS NOT NULL AS has_spec
FROM clean_neg cn
JOIN claims cl USING(publication_number)
LEFT JOIN specs sp USING(publication_number)
