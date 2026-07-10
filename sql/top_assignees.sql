WITH base AS (
  SELECT
    publication_number,
    (SELECT a.name FROM UNNEST(assignee_harmonized) a LIMIT 1) AS assignee,
    (SELECT code FROM UNNEST(cpc) WHERE first LIMIT 1) AS cpc_first
  FROM `patents-public-data.patents.publications`
  WHERE country_code='US' AND kind_code IN ('B1','B2')
    AND grant_date BETWEEN 20250601 AND 20260421
)
SELECT assignee, COUNT(*) n
FROM base
WHERE assignee IS NOT NULL
  AND ( SUBSTR(cpc_first,1,1) IN ('B','F','G','H')
        OR SUBSTR(cpc_first,1,4) IN ('A61B','A61F','A61M') )
GROUP BY assignee
ORDER BY n DESC
LIMIT 60
