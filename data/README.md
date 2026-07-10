# Data dictionary

- `defect_dataset.csv` — one row per flagged patent (36,535). Columns: publication metadata; `broadest_words` (word count of the independent claim with the fewest words); `chem_clean` (no CPC section-C/A61K/A61P code anywhere AND first-CPC not a materials-heavy B subclass); flag booleans. **Inclusion rule:** `broadest_words>311 OR has_whereby OR has_adapted OR has_brand OR (has_negative AND chem_clean) OR (has_closed AND chem_clean)`. Note: corpus-wide raw rates in `gate_results.json` (e.g., negative 0.885%) are computed over ALL patents; the dataset applies chem-clean gating to the two chemistry-sensitive flags, so the dataset-implied negative rate (0.815%) is lower by construction.
- `gate_results.json` — both adjudication passes per detector (pass 1: tallies; pass 2: per-item, see `samples/verdicts_*.json`) + min-rule floors. Published floors take the harsher pass.
- `samples/` — sampled claims per detector (hash-drawn; first 100 by publication number adjudicated), per-item pass-2 verdicts, and the parser blind-validation files (199/200 agreement; the one miss documented).
- `divided/` — the 500-claim divided-infringement sample (5 hash-residue chunks) and per-claim verdicts (8 clear / 12 possible / 480 no).
- `by_company.csv`, `by_sector.csv` — aggregates. Per the report's naming policy, companies that do not score well appear under the same descriptors used in the report; `company_mapping.csv` publishes subsidiary-mapping rules for the named companies only.

## Second-round samples (`big_samples/`)

The original 500-claim divided-infringement sample above was extended with a
non-overlapping 1,000-claim second round, adjudicated by a second model
(pooled: 19 clear / 33 borderline of 1,500). `big_samples/` also holds the
1,000-claim whereby replication (62.2% true no-weight clauses), the
1,000-patent term-support review with its adversarial re-audit, the retired
wherein screen's two adjudication passes, and the adjudication prompts
(`INSTRUCTIONS_*.md`). Pooled tallies: `big_samples_summary.json`.
