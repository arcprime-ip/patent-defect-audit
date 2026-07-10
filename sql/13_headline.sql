WITH j AS (
  SELECT f.*, (NOT c.has_C_anywhere AND NOT c.materials_subclass) AS clean
  FROM `arcip-fb471.arc5995.flags` f JOIN `arcip-fb471.arc5995.cpcflags` c USING(publication_number)
),
u AS (
  SELECT broadest_words>311 AS gt311,
    -- expected-true probability for clause flags (1 - prod(1-precision));
    -- precisions = HARSHER of the two adjudication passes per detector (see data/gate_results.json)
    1 - (1 - IF(has_negative AND clean, 0.49, 0)) * (1 - IF(has_whereby, 0.59, 0))
      * (1 - IF(has_adapted, 0.49, 0)) * (1 - IF(has_closed AND clean, 0.16, 0))
      * (1 - IF(has_brand, 0.14, 0)) AS p_clause_true,
    (has_negative AND clean) OR has_whereby OR has_adapted OR (has_closed AND clean) OR has_brand AS any_clause
  FROM j
)
SELECT
  COUNT(*) n,
  ROUND(100*COUNTIF(gt311 OR any_clause)/COUNT(*),2) AS pct_union_raw,
  ROUND(100*(COUNTIF(gt311) + SUM(IF(gt311,0,p_clause_true)))/COUNT(*),2) AS pct_union_floor,
  ROUND(100*COUNTIF(gt311)/COUNT(*),2) AS pct_gt311,
  ROUND(100*COUNTIF(any_clause AND NOT gt311)/COUNT(*),2) AS pct_clause_only_raw
FROM u
