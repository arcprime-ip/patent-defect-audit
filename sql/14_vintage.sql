WITH s AS (
  SELECT CAST(FLOOR(grant_date/10000) AS INT64) gy,
    ARRAY_LENGTH(REGEXP_EXTRACT_ALL(
      REGEXP_EXTRACT((SELECT text FROM UNNEST(claims_localized) WHERE language='en'),
                     r"(?s)1\.\s+(.*?)\s+2\.\s"),
      r"[A-Za-z0-9][A-Za-z0-9'\-\/]*")) AS w1
  FROM `patents-public-data.patents.publications`
  WHERE country_code='US' AND kind_code IN ('B1','B2')
    AND CAST(FLOOR(grant_date/10000) AS INT64) IN (2005,2010,2015,2020,2025)
    AND MOD(ABS(FARM_FINGERPRINT(publication_number)),50)=0
    AND ( SUBSTR((SELECT code FROM UNNEST(cpc) WHERE first LIMIT 1),1,1) IN ('B','F','G','H')
          OR SUBSTR((SELECT code FROM UNNEST(cpc) WHERE first LIMIT 1),1,4) IN ('A61B','A61F','A61M') )
)
SELECT gy, COUNT(*) n, ROUND(APPROX_QUANTILES(w1,100)[OFFSET(50)],0) median_claim1_words
FROM s WHERE w1 IS NOT NULL AND w1 > 5 GROUP BY gy ORDER BY gy
