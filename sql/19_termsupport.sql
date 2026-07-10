CREATE OR REPLACE TABLE `arcip-fb471.arc5995.termsupport` AS
WITH broadest AS (
  SELECT p.publication_number, p.canonical_company, p.sector,
    (SELECT AS STRUCT c.num, c.text FROM UNNEST(p.claims) c WHERE c.indep ORDER BY c.words LIMIT 1).* 
  FROM `arcip-fb471.arc5995.parsed` p
),
specs AS (
  SELECT pub.publication_number,
    (SELECT text FROM UNNEST(pub.description_localized) WHERE language='en' LIMIT 1) AS spec
  FROM `patents-public-data.patents.publications` pub
  WHERE pub.country_code='US' AND pub.kind_code IN ('B1','B2')
    AND pub.grant_date BETWEEN 20250601 AND 20260421
)
SELECT b.publication_number, b.canonical_company, b.sector, b.num AS claim_num,
  `arcip-fb471.arc5995.term_support`(b.text, s.spec) AS ts,
  s.spec IS NOT NULL AS has_spec
FROM broadest b JOIN specs s USING(publication_number)
