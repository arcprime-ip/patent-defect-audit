# 1 in 8 Patents Has a Flaw You Only Find When You Try to Enforce It

Replication package for the ArcPrime Research study (July 2026). We analyzed
all 564,109 independent claims across the 235,577 U.S. utility patents granted
from June 2025 through April 2026 in the electrical, computing, mechanical,
and medical-device arts, each patent judged against the litigated claims of
its own technology area. 12.6% carried at least one verified flag.

- **The study:** [`REPORT.md`](REPORT.md) (also published at
  [arcprime.com/insights/1-in-8-patents-has-a-flaw](https://www.arcprime.com/insights/1-in-8-patents-has-a-flaw))
- **License:** MIT ([`LICENSE`](LICENSE))

## What is in this repository

| Path | Contents |
|---|---|
| `REPORT.md` | The full study text, including methodology and scope. |
| `sql/` | The complete BigQuery pipeline, numbered in execution order: corpus filter, claim parser UDFs, flag definitions, aggregation, sampling, negative-limitation tiers, term-support measurement, the asserted-benchmark join, and the asserted-patent CPC extraction behind the technology-area segmentation. |
| `data/` | Every audit sample and per-claim verdict: the two-pass adjudications for each pattern flag, the retired screens, the three-tier negative-limitation adjudication, the 1,160-patent term-support review, and the 1,500-claim divided-infringement sample. See [`data/README.md`](data/README.md) for the data dictionary. |
| `data/big_samples/` | The 1,000-claim second-round samples (divided infringement, whereby, unsupported terms), their per-claim verdicts, the adversarial re-audit verdicts, and the adjudication prompts (`INSTRUCTIONS_*.md`). |
| `data/segmented_thresholds/` | The technology-area segmentation: per-area asserted-claim percentiles (the 265–462-word flag lines), the segmented headline / sector / company aggregation queries and their outputs, and the flat-311 sensitivity comparison described in the report's revision note. |
| `benchmark/` | The asserted-patent benchmark: 9,873 U.S. utility patents asserted in district-court litigation 2020–2025 (from public court records), the word counts of their 29,115 parsed independent claims, and each patent's first CPC and technology area (`asserted_patent_areas.csv`). Reproduces the published overall percentiles (p50 159, p90 318, p95 392) and the per-area flag lines (p90 265–462). |
| `figures/` | Figure code and inputs. `mkcharts_final.py` regenerates the company and quadrant charts from `final_company.csv`. |

## Reproducing the census

The pipeline runs on [Google Patents Public Data](https://console.cloud.google.com/marketplace/product/google_patents_public_datasets/google-patents-public-data)
on BigQuery (`patents-public-data.patents.publications`), which is free to
query within BigQuery's monthly quota. Run the `sql/` files in numeric order
against a dataset of your own; each file states its inputs at the top.
Population: US B1/B2 utility grants, 2025-06-01 to 2026-04-21, primary CPC in
sections B, F, G, H or subclasses A61B/A61F/A61M.

The narrowness flag is segmented by technology area: each patent (corpus and
benchmark alike) maps to one of nine areas via a deterministic rule on its
first CPC, and the flag line is that area's 90th percentile of asserted-claim
length. The mapping and the per-area aggregation queries are in
`data/segmented_thresholds/`; the benchmark side is exported in
`benchmark/asserted_patent_areas.csv`.

Adjudication (the false-positive review behind every published rate) was
performed by large language models against the controlling cases, using the
prompts in `data/big_samples/INSTRUCTIONS_*.md`, with every candidate hit
re-audited adversarially before being counted. Models and pass structure are
documented in the report's methodology section; per-claim verdicts for every
pass are in `data/`.

## Data sources and notes

- Patent text and metadata: Google Patents Public Data (BigQuery), reproduced
  here only as derived statistics, claim excerpts, and publication numbers.
- Litigation records: public district-court filings (CourtListener).
- The report names only companies that score well, and this repository
  follows the same policy: company-level files (`data/by_company.csv`,
  `data/defect_dataset.csv`, `figures/*.csv`) label the remaining tracked
  companies with the same descriptors used in the report (e.g. "Telecom
  equipment maker"; the tracked automakers share a single "Global automaker"
  descriptor), and `data/company_mapping.csv` and the corpus SQL publish
  subsidiary-mapping rules for the named companies only.

## Citation

> ArcPrime Research, "1 in 8 Patents Has a Flaw You Only Find When You Try to
> Enforce It" (July 2026). https://github.com/arcprime-ip/patent-defect-audit
