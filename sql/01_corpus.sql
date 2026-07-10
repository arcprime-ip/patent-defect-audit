CREATE OR REPLACE TABLE `arcip-fb471.arc5995.corpus`
CLUSTER BY sector, canonical_company AS
WITH base AS (
  SELECT
    publication_number,
    grant_date,
    CAST(FLOOR(grant_date/10000) AS INT64) AS grant_year,
    art_unit,
    (SELECT a.name FROM UNNEST(assignee_harmonized) a LIMIT 1) AS assignee_raw,
    (SELECT code FROM UNNEST(cpc) WHERE first LIMIT 1) AS cpc_first,
    (SELECT e.name FROM UNNEST(examiner) e LIMIT 1) AS examiner_primary,
    (SELECT text FROM UNNEST(claims_localized) WHERE language='en' LIMIT 1) AS claims_text
  FROM `patents-public-data.patents.publications`
  WHERE country_code='US' AND kind_code IN ('B1','B2')
    AND grant_date BETWEEN 20250601 AND 20260421
),
filt AS (
  SELECT *,
    SUBSTR(cpc_first,1,1) AS cpc_section,
    SUBSTR(cpc_first,1,4) AS cpc_subclass
  FROM base
  WHERE ( SUBSTR(cpc_first,1,1) IN ('B','F','G','H')
          OR SUBSTR(cpc_first,1,4) IN ('A61B','A61F','A61M') )
    AND claims_text IS NOT NULL AND LENGTH(claims_text) > 50
)
SELECT
  publication_number, grant_date, grant_year, art_unit, assignee_raw,
  cpc_first, cpc_section, cpc_subclass, examiner_primary, claims_text,
  LENGTH(claims_text) AS claims_charlen,
  CASE
    WHEN REGEXP_CONTAINS(assignee_raw, r'^APPLE INC') THEN 'Apple'
    WHEN assignee_raw = 'GOOGLE LLC' THEN 'Google'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^MICROSOFT') THEN 'Microsoft'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^AMAZON') THEN 'Amazon'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^META PLATFORMS|^FACEBOOK') THEN 'Meta'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^SAMSUNG ELECTRONICS|^SAMSUNG DISPLAY|^SAMSUNG SDI') THEN 'Samsung'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^TAIWAN SEMICONDUCTOR') THEN 'TSMC'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^QUALCOMM') THEN 'Qualcomm'
    WHEN assignee_raw = 'INTEL CORP' THEN 'Intel'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^MICRON TECH') THEN 'Micron'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^NVIDIA') THEN 'Nvidia'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^SK HYNIX') THEN 'SK Hynix'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^APPLIED MATERIALS') THEN 'Applied Materials'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^CISCO') THEN 'Cisco'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^SONY') THEN 'Sony'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^FORD GLOBAL') THEN 'Ford'
    -- Mapping rules for the remaining tracked companies are withheld to
    -- preserve the report's anonymization; their aggregates appear in data/
    -- under the same descriptors used in the report.
    ELSE NULL END AS canonical_company,
  CASE
    WHEN REGEXP_CONTAINS(assignee_raw, r'^APPLE INC|^GOOGLE LLC|^MICROSOFT|^AMAZON|^META PLATFORMS|^FACEBOOK|^IBM$|^INT BUSINESS MACHINES|^ORACLE|^SAP SE|^SNAP INC') THEN 'Software/Internet'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^SAMSUNG ELECTRONICS|^SAMSUNG DISPLAY|^SAMSUNG SDI|^TAIWAN SEMICONDUCTOR|^QUALCOMM|^INTEL CORP|^MICRON TECH|^NVIDIA|^SK HYNIX|^TEXAS INSTRUMENTS|^APPLIED MATERIALS') THEN 'Semiconductors/Hardware'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^HUAWEI|^ERICSSON|^NOKIA|^CISCO|^ZTE CORP') THEN 'Telecom/Networking'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^SONY|^LG ELECTRONICS|^LG DISPLAY|^LG ENERGY|^LG INNOTEK|^CANON\b|^PANASONIC') THEN 'Consumer Electronics'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^TOYOTA|^FORD GLOBAL|^GM GLOBAL|^HONDA|^HYUNDAI|^BOSCH') THEN 'Automotive'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^MEDTRONIC|^BOSTON SCIENT|^ABBOTT|^STRYKER|^INTUITIVE SURG') THEN 'Medical Devices'
    WHEN REGEXP_CONTAINS(assignee_raw, r'^CAPITAL ONE|^BANK OF AMERICA$|^VISA |^MASTERCARD|^PAYPAL|^JPMORGAN') THEN 'Fintech/Financial'
    ELSE 'Other / Market baseline' END AS sector
FROM filt
