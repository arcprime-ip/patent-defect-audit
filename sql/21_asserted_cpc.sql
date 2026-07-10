-- First CPC of each asserted benchmark patent, for the technology-area
-- segmentation of the narrowness thresholds (see data/segmented_thresholds/
-- for the per-area percentile, headline, and company aggregation queries,
-- and benchmark/asserted_patent_areas.csv for the exported result).
CREATE OR REPLACE TABLE `arcip-fb471.arc5995.asserted_cpc` AS
SELECT ac.publication_number, ac.industry,
  (SELECT code FROM UNNEST(p.cpc) WHERE first LIMIT 1) AS cpc_first
FROM `patents-public-data.patents.publications` p
JOIN `arcip-fb471.arc5995.asserted_claims` ac USING (publication_number)
WHERE p.country_code='US' AND p.kind_code IN ('B1','B2')
