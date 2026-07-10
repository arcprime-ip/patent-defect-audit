WITH thr AS (
  SELECT * FROM UNNEST([
    STRUCT('Semiconductors/Hardware' AS sector, 300 AS p90, 353 AS p95),
    ('Software/Internet', 377, 457),
    ('Telecom/Networking', 293, 342),
    ('Consumer Electronics', 317, 360),
    ('Automotive', 280, 328),
    ('Medical Devices', 337, 412),
    ('Fintech/Financial', 552, 648)])
)
SELECT canonical_company AS company, ANY_VALUE(f.sector) sector, COUNT(*) n,
  ROUND(100*COUNTIF(broadest_words>311)/COUNT(*),2) AS pct_flat311,
  ROUND(100*COUNTIF(broadest_words>t.p90)/COUNT(*),2) AS pct_ind_p90,
  ROUND(100*COUNTIF(broadest_words>t.p95)/COUNT(*),2) AS pct_ind_p95
FROM `arcip-fb471.arc5995.flags` f JOIN thr t ON t.sector = f.sector
WHERE canonical_company IS NOT NULL
GROUP BY company ORDER BY n DESC
