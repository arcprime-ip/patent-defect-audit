WITH ic AS (
  SELECT p.publication_number, LOWER(c.text) t FROM `arcip-fb471.arc5995.parsed` p, UNNEST(p.claims) c WHERE c.indep
),
exr AS (
  SELECT publication_number,
    LOGICAL_OR(
      REGEXP_CONTAINS(t, r'\b(e\.g\.|for example|for instance|preferably|in particular)\b')
      OR (REGEXP_CONTAINS(t, r'\bsuch as\b') AND NOT REGEXP_CONTAINS(t, r'\bsuch as (to|not)\b'))
    ) AS exemplary_refined
  FROM ic GROUP BY publication_number
)
SELECT
  (SELECT ROUND(100*COUNTIF(exemplary_refined)/COUNT(*),3) FROM exr) AS pct_exemplary_refined,
  (SELECT ROUND(100*COUNTIF(broadest_words>150)/COUNT(*),2) FROM `arcip-fb471.arc5995.flags`) AS pct_gt150,
  (SELECT ROUND(100*COUNTIF(broadest_words BETWEEN 201 AND 311)/COUNT(*),2) FROM `arcip-fb471.arc5995.flags`) AS pct_200_311,
  (SELECT ROUND(100*COUNTIF(broadest_words>311)/COUNT(*),2) FROM `arcip-fb471.arc5995.flags`) AS pct_gt311,
  (SELECT ROUND(100*COUNTIF(broadest_words>380)/COUNT(*),2) FROM `arcip-fb471.arc5995.flags`) AS pct_gt380,
  -- raw per-patent composite: any high-risk-ish deterministic flag (context only; each discounted separately in report)
  (SELECT ROUND(100*COUNTIF(has_closed OR has_negative OR has_whereby OR broadest_words>311)/COUNT(*),2) FROM `arcip-fb471.arc5995.flags`) AS pct_any_hr_raw
