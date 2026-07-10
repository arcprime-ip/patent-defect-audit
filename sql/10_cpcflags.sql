CREATE OR REPLACE TABLE `arcip-fb471.arc5995.cpcflags` AS
SELECT
  publication_number,
  -- any CPC in chemistry section C, or pharma A61K/A61P, anywhere in the array
  (SELECT LOGICAL_OR(SUBSTR(c.code,1,1)='C' OR SUBSTR(c.code,1,4) IN ('A61K','A61P')) FROM UNNEST(cpc) c) AS has_C_anywhere,
  -- first-CPC subclass is a chemistry/materials-heavy B (or B82 nano) class
  (SELECT SUBSTR(code,1,4) FROM UNNEST(cpc) WHERE first LIMIT 1) IN
    ('B01','B03','B05','B09','B22','B27','B29','B32','B41','B44','B82','B81') AS materials_subclass
FROM `patents-public-data.patents.publications`
WHERE country_code='US' AND kind_code IN ('B1','B2')
  AND grant_date BETWEEN 20250601 AND 20260421
