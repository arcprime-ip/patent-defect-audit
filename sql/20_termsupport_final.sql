CREATE OR REPLACE TABLE `arcip-fb471.arc5995.termsupport_final` AS
WITH exploded AS (
  SELECT publication_number, canonical_company, sector, TRIM(w) AS w
  FROM `arcip-fb471.arc5995.termsupport`, UNNEST(SPLIT(ts.missing, ', ')) w
  WHERE ts.n_missing>0 AND TRIM(w) != ''
),
common AS (   -- drafting vocabulary: absent across many unrelated patents
  SELECT w FROM exploded GROUP BY w HAVING COUNT(*) >= 100
),
rare AS (
  SELECT e.publication_number, ANY_VALUE(e.canonical_company) canonical_company, ANY_VALUE(e.sector) sector,
         ARRAY_AGG(e.w ORDER BY e.w LIMIT 10) AS rare_missing, COUNT(*) n_rare
  FROM exploded e LEFT JOIN common c USING(w)
  WHERE c.w IS NULL
  GROUP BY e.publication_number
)
SELECT * FROM rare
