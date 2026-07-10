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
  SELECT canonical_company, sector, broadest_words,
    broadest_words>311 AS gt311,
    broadest_words>t.p90 AS gt_p90,
    broadest_words>t.p95 AS gt_p95,
    IF(neg_verified,1,0) + IF(has_whereby,0.59,0) + IF(has_adapted,0.49,0)
      + IF(has_closed AND clean,0.16,0) + IF(has_brand,0.14,0) AS exp_defect_flags,
    1 - (1 - IF(neg_verified, 1, 0)) * (1 - IF(has_whereby, 0.59, 0))
      * (1 - IF(has_adapted, 0.49, 0)) * (1 - IF(has_closed AND clean, 0.16, 0))
      * (1 - IF(has_brand, 0.14, 0)) AS p_defect_true
  FROM f JOIN thr t USING (area)
  WHERE canonical_company IS NOT NULL
)
SELECT canonical_company AS company, ANY_VALUE(sector) AS sector, COUNT(*) AS n,
  ROUND(APPROX_QUANTILES(broadest_words,100)[OFFSET(50)],0) AS med_words,
  ROUND(100*COUNTIF(gt311)/COUNT(*),2) AS pct_gt311,
  ROUND(100*COUNTIF(gt_p90)/COUNT(*),2) AS pct_area_p90,
  ROUND(100*COUNTIF(gt_p95)/COUNT(*),2) AS pct_area_p95,
  ROUND(100*SUM(p_defect_true)/COUNT(*),2) AS pct_defect_flags,
  ROUND((COUNTIF(gt311)+SUM(exp_defect_flags))/COUNT(*),4) AS flags_per_patent_flat,
  ROUND((COUNTIF(gt_p90)+SUM(exp_defect_flags))/COUNT(*),4) AS flags_per_patent_p90,
  ROUND((COUNTIF(gt_p95)+SUM(exp_defect_flags))/COUNT(*),4) AS flags_per_patent_p95
FROM u GROUP BY company ORDER BY flags_per_patent_p90
