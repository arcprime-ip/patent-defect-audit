SELECT
  MAX(grant_date) AS max_grant,
  COUNTIF(grant_date >= 20250601) AS granted_since_jun2025,
  COUNTIF(grant_date >= 20260101) AS granted_2026,
  COUNTIF(grant_date >= 20251201) AS granted_since_dec2025
FROM `patents-public-data.patents.publications`
WHERE country_code='US' AND kind_code IN ('B1','B2')
