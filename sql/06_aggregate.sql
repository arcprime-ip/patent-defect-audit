-- Composite + per-detector rates, overall and by segment, with broadest-claim percentiles
CREATE OR REPLACE TABLE `arcip-fb471.arc5995.agg_company` AS
SELECT
  COALESCE(canonical_company,'(market baseline)') AS company,
  ANY_VALUE(sector) AS sector,
  COUNT(*) AS n,
  ROUND(APPROX_QUANTILES(broadest_words,100)[OFFSET(50)],0) AS median_broadest_words,
  ROUND(APPROX_QUANTILES(broadest_words,100)[OFFSET(90)],0) AS p90_broadest_words,
  ROUND(100*COUNTIF(broadest_words>150)/COUNT(*),2) AS pct_gt150,
  ROUND(100*COUNTIF(broadest_words>311)/COUNT(*),2) AS pct_gt311,
  ROUND(100*COUNTIF(has_closed)/COUNT(*),3)   AS pct_closed,
  ROUND(100*COUNTIF(has_ipxl)/COUNT(*),3)     AS pct_ipxl,
  ROUND(100*COUNTIF(has_negative)/COUNT(*),3) AS pct_negative,
  ROUND(100*COUNTIF(has_exemplary)/COUNT(*),3)AS pct_exemplary,
  ROUND(100*COUNTIF(has_whereby)/COUNT(*),3)  AS pct_whereby,
  ROUND(100*COUNTIF(has_adapted)/COUNT(*),3)  AS pct_adapted,
  ROUND(100*COUNTIF(has_brand)/COUNT(*),3)    AS pct_brand,
FROM `arcip-fb471.arc5995.flags`
GROUP BY company
ORDER BY n DESC;

CREATE OR REPLACE TABLE `arcip-fb471.arc5995.agg_sector` AS
SELECT sector, COUNT(*) n,
  ROUND(APPROX_QUANTILES(broadest_words,100)[OFFSET(50)],0) median_broadest_words,
  ROUND(100*COUNTIF(broadest_words>311)/COUNT(*),2) pct_gt311,
  ROUND(100*COUNTIF(has_ipxl)/COUNT(*),3) pct_ipxl,
  ROUND(100*COUNTIF(has_closed)/COUNT(*),3) pct_closed,
  ROUND(100*COUNTIF(has_negative)/COUNT(*),3) pct_negative,
  ROUND(100*COUNTIF(has_whereby)/COUNT(*),3) pct_whereby,
  ROUND(100*COUNTIF(has_adapted)/COUNT(*),3) pct_adapted
FROM `arcip-fb471.arc5995.flags` GROUP BY sector ORDER BY n DESC;
