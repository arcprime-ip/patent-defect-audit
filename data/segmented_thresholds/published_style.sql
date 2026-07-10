WITH thr AS (
  SELECT * FROM UNNEST([
    STRUCT('medical_devices' AS area, 182 AS p50, 361 AS p90, 418 AS p95),
    ('fintech_business', 213, 462, 591),
    ('computing_software', 169, 335, 402),
    ('telecom_networking', 163, 307, 372),
    ('semiconductors_memory', 140, 265, 332),
    ('electrical_hardware', 153, 297, 414),
    ('instruments_optics_physics', 158, 306, 359),
    ('transport_automotive', 169, 304, 371),
    ('mechanical_industrial', 172, 340, 410)])
),
f AS (
  SELECT ff.*, (NOT c.has_C_anywhere AND NOT c.materials_subclass) AS clean,
    nu.publication_number IS NOT NULL AS neg_verified,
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
  FROM `arcip-fb471.arc5995.flags` ff
  JOIN `arcip-fb471.arc5995.cpcflags` c USING (publication_number)
  LEFT JOIN `arcip-fb471.arc5995.neg_unsupported` nu USING (publication_number)
),
u AS (
  SELECT f.area, canonical_company, sector,
    broadest_words>311 AS gt311,
    broadest_words>t.p90 AS gt_p90,
    broadest_words>t.p95 AS gt_p95,
    broadest_words>t.p50 AS gt_p50,
    1 - (1 - IF(neg_verified, 1, 0)) * (1 - IF(has_whereby, 0.59, 0))
      * (1 - IF(has_adapted, 0.49, 0)) * (1 - IF(has_closed AND clean, 0.16, 0))
      * (1 - IF(has_brand, 0.14, 0)) AS p_clause_true
  FROM f JOIN thr t USING (area)
)
SELECT 'headline' AS block, 'all' AS seg, COUNT(*) n,
  COUNTIF(gt_p90) AS n_narrow_p90,
  ROUND(100*COUNTIF(gt311)/COUNT(*),2) AS narrow_flat,
  ROUND(100*COUNTIF(gt_p90)/COUNT(*),2) AS narrow_p90,
  ROUND(100*COUNTIF(gt_p95)/COUNT(*),2) AS narrow_p95,
  ROUND(100*COUNTIF(gt_p50)/COUNT(*),1) AS pct_above_area_median,
  ROUND(100*(COUNTIF(gt311) + SUM(IF(gt311,0,p_clause_true)))/COUNT(*),2) AS headline_flat,
  ROUND(100*(COUNTIF(gt_p90) + SUM(IF(gt_p90,0,p_clause_true)))/COUNT(*),2) AS headline_p90,
  ROUND(100*(COUNTIF(gt_p95) + SUM(IF(gt_p95,0,p_clause_true)))/COUNT(*),2) AS headline_p95
FROM u
UNION ALL
SELECT 'tracked_split', IF(canonical_company IS NULL,'baseline','tracked'), COUNT(*), COUNTIF(gt_p90),
  ROUND(100*COUNTIF(gt311)/COUNT(*),2), ROUND(100*COUNTIF(gt_p90)/COUNT(*),2),
  ROUND(100*COUNTIF(gt_p95)/COUNT(*),2), ROUND(100*COUNTIF(gt_p50)/COUNT(*),1),
  ROUND(100*(COUNTIF(gt311) + SUM(IF(gt311,0,p_clause_true)))/COUNT(*),2),
  ROUND(100*(COUNTIF(gt_p90) + SUM(IF(gt_p90,0,p_clause_true)))/COUNT(*),2),
  ROUND(100*(COUNTIF(gt_p95) + SUM(IF(gt_p95,0,p_clause_true)))/COUNT(*),2)
FROM u GROUP BY 2
UNION ALL
SELECT 'sector', sector, COUNT(*), COUNTIF(gt_p90),
  ROUND(100*COUNTIF(gt311)/COUNT(*),2), ROUND(100*COUNTIF(gt_p90)/COUNT(*),2),
  ROUND(100*COUNTIF(gt_p95)/COUNT(*),2), ROUND(100*COUNTIF(gt_p50)/COUNT(*),1),
  NULL, NULL, NULL
FROM u GROUP BY 2
ORDER BY block, seg
