WITH thr AS (
  SELECT * FROM UNNEST([
    STRUCT('medical_devices' AS area, 361 AS p90, 418 AS p95),
    ('fintech_business', 462, 591),
    ('computing_software', 335, 402),
    ('telecom_networking', 307, 372),
    ('semiconductors_memory', 265, 332),
    ('electrical_hardware', 297, 414),
    ('instruments_optics_physics', 306, 359),
    ('transport_automotive', 304, 371),
    ('mechanical_industrial', 340, 410)])
),
f AS (
  SELECT *,
    CASE
      WHEN SUBSTR(cpc_first,1,4) IN ('A61B','A61F','A61M') THEN 'medical_devices'
      WHEN SUBSTR(cpc_first,1,4) = 'G06Q' THEN 'fintech_business'
      WHEN SUBSTR(cpc_first,1,3) IN ('G06','G16') THEN 'computing_software'
      WHEN SUBSTR(cpc_first,1,3) = 'H04' THEN 'telecom_networking'
      WHEN SUBSTR(cpc_first,1,4) = 'H01L' OR SUBSTR(cpc_first,1,3) IN ('H10','G11') THEN 'semiconductors_memory'
      WHEN SUBSTR(cpc_first,1,1) = 'H' THEN 'electrical_hardware'
      WHEN SUBSTR(cpc_first,1,1) = 'G' THEN 'instruments_optics_physics'
      WHEN SUBSTR(cpc_first,1,3) BETWEEN 'B60' AND 'B64' THEN 'transport_automotive'
      WHEN SUBSTR(cpc_first,1,1) IN ('B','F') THEN 'mechanical_industrial'
      ELSE 'out_of_scope' END AS area
  FROM `arcip-fb471.arc5995.flags`
),
j AS (SELECT f.*, t.p90, t.p95 FROM f JOIN thr t USING (area))
SELECT
  COALESCE(canonical_company,'(market baseline)') AS company,
  ANY_VALUE(sector) AS sector,
  COUNT(*) AS n,
  ROUND(100*COUNTIF(broadest_words>311)/COUNT(*),2) AS pct_flat311,
  ROUND(100*COUNTIF(broadest_words>p90)/COUNT(*),2) AS pct_area_p90,
  ROUND(100*COUNTIF(broadest_words>p95)/COUNT(*),2) AS pct_area_p95
FROM j
GROUP BY company ORDER BY n DESC
