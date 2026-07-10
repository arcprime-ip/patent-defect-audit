CREATE OR REPLACE TABLE `arcip-fb471.arc5995.defect_dataset` AS
SELECT f.publication_number, f.grant_date, f.canonical_company, f.sector, f.cpc_first, f.art_unit,
       f.broadest_words, f.n_indep, f.n_claims,
       (NOT cf.has_C_anywhere AND NOT cf.materials_subclass) AS chem_clean,
       f.broadest_words>311 AS long_gt311, f.broadest_words>150 AS long_gt150,
       f.has_closed, f.has_negative, f.has_whereby, f.has_adapted, f.has_brand
FROM `arcip-fb471.arc5995.flags` f JOIN `arcip-fb471.arc5995.cpcflags` cf USING(publication_number)
