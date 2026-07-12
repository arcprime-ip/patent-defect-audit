# 1 in 8 Patents Has a Flaw You Only Find When You Try to Enforce It

## We analyzed all 564,109 independent claims across the 235,577 utility patents granted from June 2025 through April 2026 in the electrical, computing, mechanical, and medical-device arts. 12.6% carried at least one flag, each patent judged against the litigated claims of its own technology area.

---

## Executive Summary

Patent examiners check whether an invention is new. Whether the patent will hold up when its owner tries to use it is a different question, and the first time it gets asked is usually in litigation. In the asserted patents behind this study's benchmark, the median gap between grant and assertion is six years; for more than a quarter of them, it is over ten. In the meantime, a specific set of drafting problems keeps passing through examination and into granted patents.

We measured those problems in every one of the grants, checked the candidate hits against the governing case law, and subtracted the false positives before publishing. Each number below is the verified figure that remains.

**One new patent in eight (12.6%) carries at least one verified flag.**

Narrowness flags supply most of the headline number. A patent picks up a narrowness flag when even its broadest claim is longer, and therefore narrower, than 90% of the claims in patents that actually get asserted in litigation **in its own technology area**. Litigated claim length differs by field, so the line is drawn per field: 265 words in semiconductors, 335 in computing, 462 in fintech. The median asserted claim runs 159 words; every technology area's median falls between 140 and 213.

The other 1.6 points come from defect flags. Courts have ruled on each of the problems in this family; the most severe are method claims that no single company can infringe, because the claimed steps are split across actors that nobody controls. Roughly 1,900 such claims issued in the past year. The gap between the cleanest and the highest-flagged large filers is a factor of 28; Section 4 has the chart. Section 3 lists the findings, and Sections 5 and 6 walk through the evidence.

The pipeline is published and the statistics re-derive from public data. Each example links to a real patent with the owner's name on it. In the rankings, only companies that score well are named.

---

## 1. What we looked for

A patent's independent claims are the stand-alone sentences that define its broadest protection. We checked them for two families of flags.

**Narrowness flags.** A product infringes a claim only if it does everything the claim requires. Each added word is therefore one more thing a competitor can decline to do, so a longer claim is a narrower one. We flag a patent only in the extreme case: when even its broadest claim is longer than 90% of the litigated claims **from its own technology area**. The line is drawn separately for each of nine technology areas, assigned from the patent office's classification codes, and runs from 265 words in semiconductors to 462 in fintech (the full table is in Section 2). A long claim is lawful, and claims naturally run longer in some fields than others: drafters add wording when a field is crowded with earlier inventions, and in software and fintech a decade of shifting rules about what is even eligible for a patent (§101) has forced them to accept extra wording, in negotiation with an examiner, to get the patent granted at all. Measuring each patent against the enforced patents of its own field absorbs that effect, so what the flag tracks is how much protection survived the process, relative to the patents from the same field that actually get enforced.

**Defect flags.** Six drafting defects, each one already ruled on by the courts or the patent office. Four can be measured from the claim text of all 235,577 patents. The other two — divided infringement and unsupported claim terms — can only be judged by reading each claim individually (who performs each step, and whether the patent's descriptive text supports each term), so they are measured on random samples and reported alongside the 12.6% headline rather than inside it:

| Flag                            | Legal basis                                                                            | What it does to the owner                                                                                                            | Real example                                                                                                                                                                              |
| ------------------------------- | -------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Divided infringement            | _BMC Resources v. Paymentech_ (Fed. Cir. 2007); _Akamai v. Limelight_ (Fed. Cir. 2015) | A method claim whose steps are split between independent actors, none of whom performs every step.                                   | _"having said **user** employ a measuring tool…"_ then the **provider** _"determining a matching product identifier…"_ ([US-12370293-B2](https://patents.google.com/patent/US12370293B2)) |
| Unsupported claim term          | 35 U.S.C. §112(a) written description                                                  | A substantive claim limitation the specification never describes. Invalidation risk, often introduced by examiner-driven amendments. | Claims a _"metalloproteinase"_ biomarker; the spec's biomarker disclosure never mentions one ([US-12385909-B2](https://patents.google.com/patent/US12385909B2))                           |
| Unsupported negative limitation | _Santarus v. Par_ (Fed. Cir. 2012); _Novartis v. Accord_ (Fed. Cir. 2022)              | A claimed exclusion ("free of X") whose specification provides no basis. Invalidation risk.                                          | Claim excludes _"silicide"_; the spec discusses silicide only as a present component, never a reason to omit it ([US-12446300-B2](https://patents.google.com/patent/US12446300B2))        |
| No-weight "whereby" clause      | _Texas Instruments v. ITC_ (Fed. Cir. 1993)                                            | A result-only clause a judge reads out of the claim entirely.                                                                        | _"whereby disaster recovery is accomplished without data resynchronization"_ ([US-12373315-B2](https://patents.google.com/patent/US12373315B2))                                           |
| Ambiguous "adapted to"          | _In re Giannelli_ (Fed. Cir. 2014)                                                     | Capability language courts construe two incompatible ways, so the claim's scope is unknown until a court rules.                      | A bare network _"adapted to match… adapted to store… adapted to communicate"_ with no structure pinning the function ([US-12490107-B2](https://patents.google.com/patent/US12490107B2))   |
| Closed transition               | MPEP 2111.03                                                                           | "Consisting of" instead of "comprising" seals the claim against any added element.                                                   | _"A portable food warmer **consisting of**"_ five parts; a product with a sixth part no longer infringes ([US-12349833-B1](https://patents.google.com/patent/US12349833B1))               |

We also tested four other defect categories that did not survive false-positive review; the methodology section describes them, and their samples and verdicts ship with the study's data files.

**What the flags do not measure.** Every flag in this study comes from reading the patent's own text. The test that decides what a patent is actually worth is a different one: does a real product practice the claim, element by element? We did not run that test. A cleanly drafted claim that no product practices protects nothing, and a flagged claim that a competitor practices anyway can still carry a licensing program. Mapping claims to products is its own study. These flags say whether a claim is ready for enforcement, not whether there is anything to enforce it against.

One flag also understates its own defect. Written-description support is a gradient: a claim term can be described thoroughly, described thinly, or not described at all. The unsupported-claim-term flag counts only the far end, a substantive term that appears nowhere in the specification. The bar is deliberately low. Drafters often copy the claims into the specification's summary as standard practice, and a term supported only by that copy satisfies the flag, even though many would consider that the absolute minimum threshold of acceptability. Terms that are merely under-described involve judgment calls we did not attempt at scale, so they are not counted. On that flag, our number is a floor.

---

## 2. The sources

**The corpus.** Google Patents Public Data on BigQuery, the standard public dataset of USPTO records. Every U.S. utility patent granted June 1, 2025 through April 21, 2026 whose primary technology classification (CPC) is in the electrical, computing, physics, mechanical, or medical-device arts: 235,577 patents. Chemistry, pharmaceuticals, and biotech are excluded, because constructions we flag elsewhere (closed transitions, exclusions) are standard intentional practice in those fields and would inflate the counts.

**The benchmark.** The narrowness flag needs a yardstick built from claims that demonstrably matter. We assembled 9,873 U.S. utility patents asserted in district-court litigation from 2020 through 2025, from public court records, and ran their 29,115 independent claims through the same parser. The median asserted claim runs 159 words. The 90th percentile is 318. The 95th is 392. (There is a selection story here, and it works in the benchmark's favor: owners rarely assert patents they expect to lose, which is what makes asserted claims a reasonable picture of what enforceable coverage looks like.)

The typical asserted claim is nearly the same length in every technology area — but the longest claims are not, and the flag is drawn among the longest claims. So the yardstick is split by field: each asserted patent is assigned a technology area from its own classification (the same rule later applied to every patent in the corpus), and each area contributes its own flag line — the length that only one in ten of its litigated claims exceeds:

| Technology area (by first CPC)             | Asserted patents | Median claim (words) | p90 (flag line) | p95 |
| ------------------------------------------ | ---------------: | -------------------: | --------------: | --: |
| Semiconductors / memory (H01L, H10, G11)   |              374 |                  140 |             265 | 332 |
| Electrical hardware (other H01–H05)        |              452 |                  153 |             297 | 414 |
| Transport / automotive (B60–B64)           |              238 |                  169 |             304 | 371 |
| Instruments / optics / physics (other G)   |              805 |                  158 |             306 | 359 |
| Telecom / networking (H04)                 |            2,324 |                  163 |             307 | 372 |
| Computing / software (G06 excl. G06Q, G16) |            1,475 |                  169 |             335 | 402 |
| Mechanical / industrial (other B, F)       |              692 |                  172 |             340 | 410 |
| Medical devices (A61B, A61F, A61M)         |              442 |                  182 |             361 | 418 |
| Fintech / business methods (G06Q)          |              606 |                  213 |             462 | 591 |

The typical claim lengths sit close together, 140 to 213 words, but the flag lines do not: they run from 265 to 462, a 1.7x range. That is why a single line for all fields does not work. As a cross-check, we also rebuilt the yardstick grouping lawsuits by the suing company's industry instead of by the patent's classification, and it gives the same picture: typical lengths of 152 to 235 words, flag lines of 280 to 552.

---

## 3. Findings at a glance

**1.** Of 235,577 patents examined, 12.6% carried at least one verified flag, each patent measured against the litigated claims of its own technology area.

**2.** Some companies had 28 times the flags of others. Cleanest large portfolio: a 1.0% flag rate. Highest: 26.9%.

**3.** Narrowness accounts for nearly all of it (10.9 of the 12.6 points). The median new patent's broadest claim runs 174 words; the median _asserted_ claim runs 159. For 55% of new patents, even the broadest claim exceeds the asserted median of their own technology area.

**4.** In a 1,500-claim sample, 1.3% of independent method claims were clearly divided: as written, no single actor performs every step. The statistical margin of error puts the true rate between 0.8% and 2.0%.

**5.** Two defects require reading the specification, and both are rare. 368 patents (0.16% of the corpus) claim an exclusion the specification gives no basis for. And 7 of 1,160 individually reviewed patents (0.6%) claim a term the specification never describes, a higher rate than two of the defects measured across the full corpus.

---

## 4. A 28-fold spread between companies

![Flag rate: 10 lowest vs. 10 highest companies](figures/fig_final_company.svg)

Among companies with at least 140 grants in the window, all filing through the same office under the same rules, flag rates ran from 1.0% to 26.9%. The ten cleanest portfolios include Qualcomm, Nvidia, and Intel; the ten highest include two major banks and two payment networks. These figures already give every company the benefit of its field: each patent is flagged only against the litigated claims of its own technology area, so a fintech patent has to be long _by fintech standards_ (past 462 words) to count. The banks and payment networks top the list anyway.

The named incumbents we track did hold an edge in aggregate, with a flag rate of 7.6% against 14.2% for the rest of the market. But the range within the tracked group is far wider than the gap between the groups.

The clean end is dominated by semiconductor firms (Qualcomm, SK Hynix, Nvidia, Intel, Micron, TSMC), whose portfolios pair short claims with near-zero defect flags. The high end mixes two very different failure modes, mapped in Section 6. In the rankings, we name only the companies that score well; poor scorers appear anonymized ("a payments network," "one major U.S. bank"). Patent examples are the one exception, since each links to a public record, and the record carries the owner's name.

---

## 5. The flags, by prevalence

### Narrowness: 10.9% of patents flagged; 55% above their field's asserted median

![Top-decile-long claim rate, by industry](figures/fig_labs_industry.svg)

A typical new patent's broadest claim, at 174 words, is already past the 159-word asserted median. In 55% of new patents, not one independent claim comes in under the asserted median of the patent's own technology area. The flag is reserved for patents whose _best_ claim is longer than 90% of everything that gets enforced in their field. Those patents are 10.9% of the corpus. In absolute terms, more than 25,000 of them issued in under a year. One percent have no independent claim under 602 words.

> ### A 1,258-word claim (Bank of America)
>
> **[US-12381868-B2](https://patents.google.com/patent/US12381868B2), claim 1 (the patent's broadest):**
>
> _A method for securely accessing a web site through non-password authentication of a user, the method comprising:_
>
> - _receiving, by a portal executing on a server, a portal access request from a user computing device…_
> - _transmitting, by the portal executing on the server, authentication instructions to the user computing device…_
> - _scanning, by the user computing device, a portal-page login for the user, wherein the portal-page login includes biometric data…_
> - _…and dozens of further limitations. The full claim runs 1,258 words._
>
> To infringe, a product has to practice all 1,258 words; skipping any single requirement puts it outside the patent. Visa's [US-12354091-B2](https://patents.google.com/patent/US12354091B2) is built the same way, and its _shortest_ independent claim is 1,013 words. Google's [US-12533800-B2](https://patents.google.com/patent/US12533800B2), which covers training a reinforcement-learning agent, has no independent claim under 649 words.

> ### A 62-word claim that gets asserted (American Express)
>
> **[US-8584938-B2](https://patents.google.com/patent/US8584938B2), claim 14 (the patent's broadest):**
>
> - _A method comprising:_
> - _replacing, by a computer-based system for creating a second account code, a first portion of a first account code with data to create the second account code, wherein a second portion of the second account code is associated with a second portion of the first account code; and_
> - _wherein the second account code may be used for a transaction._
>
> That is the entire claim — replacing part of an account number with a substitute code, in 62 words, one-twentieth the length of the Bank of America claim above. This American Express patent has been asserted in district-court litigation, and it is what enforced fintech drafting looks like: the median independent claim asserted in fintech runs 213 words. Other asserted fintech patents read the same way: PayPal's [US-7693937-B2](https://patents.google.com/patent/US7693937B2), asserted against RetailMeNot, has a 132-word broadest claim, and USAA's [US-8977571-B1](https://patents.google.com/patent/US8977571B1), a mobile check-deposit patent asserted against PNC Bank, has 99 words.

By industry, banking and payments patents still stand apart — and the comparison is fair, because each field is measured against its own flag line. Even though a fintech patent has to pass 462 words to trip the flag, 15.1% of banking and payments patents do. Semiconductors run 3.9% against their 265-word line, and medical devices 3.5%. These portfolios are long even by the standard of the fintech claims that get enforced. One qualification survives, and it points toward understatement: companies tend to assert their shortest, broadest patents, so every flag line is generous and the rates here are floors, not ceilings.

Median claim-1 length rose from 138 words in 2005 to 181 in 2015, and it has stayed there since, sitting at 188 in 2025.

### Divided infringement: 1.3% of method claims (sampled)

Half of all patents (49.6%) contain at least one independent method claim, for a total of 147,530 in the window. Under _BMC/Akamai_, a method claim is infringed only when one party performs or controls every step. The question "how many actors does this claim require?" has to be answered claim by claim, so we drew 1,500 method claims at random and judged each one, counting only the clear cases. 1.3% carried a clear divided-infringement defect (19 of 1,500; the margin of error puts the true rate between 0.8% and 2.0%). Another 2.2% were borderline. Applied to the 147,530 method claims in the window, the clear-case rate works out to about 1,900. The defect is avoidable by construction, since a claim that anchors every step to a single actor cannot be divided. The per-claim verdicts are in the data appendix. Because the rate is sample-measured, it is kept out of the 12.6% headline and reported on its own.

> ### A method split between two actors
>
> **[US-12370293-B2](https://patents.google.com/patent/US12370293B2), claim 1**, fitting a breast-pump flange. The claimed steps, by actor:
>
> - **The customer:** _"having said user employ a measuring tool to measure an actual diameter of a nipple of their breast"_
> - **The customer:** _"having said user communicate said actual diameter to said system provider"_
> - **The company:** _"determining a matching product identifier… by comparing said actual diameter… to the respective known diameters…"_
> - **The company:** _"communicating said matching product identifier to said user"_
>
> Two independent actors, each performing required steps. Under _BMC/Akamai_, neither infringes alone, and unless one party directs or controls the other, nobody infringes. [US-12393942-B2](https://patents.google.com/patent/US12393942B2) goes further, distributing its steps across four separate parties.

> ### A platoon nobody infringes alone
>
> **[US-12321179-B2](https://patents.google.com/patent/US12321179B2), claim 1**, from Toyota, one of the ten largest filers we tracked, with 2,313 patents in the window. The claim forms a vehicle platoon, and its steps split across three actors:
>
> - **The driver's car:** _"receiving, by a vehicle system of a first vehicle, a first request to join a vehicle platoon from a user"_
> - **A server:** _"receiving, by a server, requests to form a vehicle platoon from a plurality of vehicles including the first vehicle"_
> - **The other cars:** _"exchanging messages… between the plurality of vehicles based on the contract and autonomously navigating the plurality of vehicles, by autonomous driving modules of the plurality of vehicles"_
>
> The car, the server, and the rest of the platoon each perform required steps, so no single party practices the claim. The flag is not a small-filer problem: it turns up in the portfolios of the most experienced filers in the corpus.

### "Adapted to": 1.1% of patents

When a claim says a part is "adapted to" do something, courts have read the phrase two ways: as "designed to" (_Giannelli_) or as merely "capable of." Those are incompatible scopes, and the question gets resolved only at claim construction, long after the drafting decisions were made. The flag concentrates in medical devices, where three of the best-known makers run 12 to 14% on it, because describing an instrument by what its parts are adapted to do is the field's natural idiom.

### No-weight "whereby": 0.6% of patents

A "whereby" clause that merely restates the result of the recited steps gets no patentable weight. A judge reads the claim as if the clause were not there.

> ### Dell's closing clause
>
> **[US-12373315-B2](https://patents.google.com/patent/US12373315B2)** ends its storage claim:
>
> - _"…migrating the host IO traffic of the second group of host servers from the secondary replica to the secondary staging volume;"_
> - **_"whereby disaster recovery is accomplished without data resynchronization between the primary replica and the secondary replica."_**
>
> If everything before the whereby is known art, the final clause cannot save the claim, because under _Texas Instruments_ it carries no patentable weight.

One telecom-equipment maker writes claims through a house-style _"whereby the device is operative to: …"_ construction more often than any other large filer. But a whereby clause that _introduces_ the operative steps gets full weight under _Texas Instruments_, and adjudication confirms it: 93% of that company's reviewed whereby clauses are genuine limitations, and its verified rate is closer to 1%. Every company figure in this report reflects that kind of correction; the methodology explains how.

### Unsupported claim terms: 0.6% of patents (sampled)

Claims are routinely amended during examination, years after the specification was written. Sometimes an amendment introduces a term the specification never describes. That is a defect under the patent statute's written-description requirement (§112(a)), and the only reliable way to find it is to read each claim against its own specification. We reviewed 1,160 randomly drawn patents, taking the 3 to 5 most substantive terms from each patent's broadest claim and checking every one against the specification, with synonyms and paraphrase counting as support. Every candidate hit was then re-checked by a second, deliberately skeptical review before being counted. 7 of 1,160 patents claimed a term with no support anywhere in their specification (0.6%; margin of error 0.3 to 1.2%). That ties the whereby flag and exceeds both verified negative limitations and closed transitions.

> ### The biomarker that is not in the specification
>
> **[US-12385909-B2](https://patents.google.com/patent/US12385909B2)** claims a **"metalloproteinase"** biomarker. The specification has a section listing the biomarkers the invention can use, and metalloproteinase is not in it. Amazon's **[US-12340147-B1](https://patents.google.com/patent/US12340147B1)** claims selecting a _"subset of application functionality permitted"_ for a voice-identified user profile, which is feature permissioning in a specification about content personalization; the words never appear. **[US-12446356-B2](https://patents.google.com/patent/US12446356B2)** claims a metal layer with _"discontinuities to expose side surfaces"_, a phrase with no textual anchor anywhere in the specification. **[US-12437270-B2](https://patents.google.com/patent/US12437270B2)** claims a _"calling state system"_ and an _"event listener"_ that its specification never describes.

### Unsupported negative limitations: 0.16% of patents (verified by reading the specs)

A claim may exclude something ("free of adhesive") if the specification shows the inventors contemplated the exclusion. Under _Novartis v. Accord_, a specification that never brings the exclusion up is fatal to the claim. Whether any given exclusion survives depends on its own specification, so we read the specifications behind all 1,854 flagged patents and sorted them into three groups. In 836 of them (45%), the specification explicitly supports the exclusion. Another 621 mention the excluded ingredient, but never as something to leave out; reading each one individually, we found 250 adequately supported and 368 not — in those, the ingredient appears only as a required component, which gives no basis for excluding it. The final 397 never mention the term at all, but a close review of a sample showed that 94% are wording mismatches rather than real gaps, leaving only 6% genuinely silent. The result: 368 individually verified unsupported exclusions, 0.16% of the corpus, plus an estimated 60 more from the sampled groups.

### Closed transitions: 0.02% of patents

A claim that opens with "consisting of" covers the listed elements and nothing more; "comprising" would have left it open to additions. About one patent in five thousand does this, making it the rarest flag in the study.

> ### The food warmer
>
> **[US-12349833-B1](https://patents.google.com/patent/US12349833B1), claim 1:** _"A portable food warmer **consisting of**:"_
>
> - _a base (three nesting segments)_
> - _a cover (flexible dome, elastic band)_
> - _a controller_
> - _a regulator_
> - _a thermal bag_
>
> "Consisting of" means these five elements _and nothing else_, so a version with a handle or a light falls outside the claim. The examiner had no reason to object; MPEP 2111.03 treats the two transitions as settled terms of art, and the claim is applied as written.

---

## 6. Two failure modes

![Narrowness vs. verified defect rate for large portfolios](figures/fig_final_scatter.svg)

Across large portfolios, narrowness and defect rates are nearly uncorrelated. Companies that fail one measure almost never fail the other.

The far right of the chart is the narrowness mode. One major U.S. bank has no claim under 260 words in its median patent, with a defect-flag rate near zero. The drafting is careful, and the coverage still sits among the longest 10% of the claims that actually get enforced. The top is the defect mode: a telecom-equipment maker at 11% verified defect flags with claims of ordinary length (a figure that overstates even so, since the company's house style trips the whereby flag at well above the average false-positive rate; see the whereby section above). The lower left is where both numbers are small: Qualcomm at 0.16% verified defect flags on a 132-word median, along with Nvidia, Meta, Intel, and SK Hynix, across thousands of patents each.

The danger zone is where both problems meet: a median claim over 200 words, beyond the asserted median of every technology area but fintech, and a defect rate more than double the market's 1.9%. Exactly one large portfolio lands there. It is a payments network with a 248-word median claim and a 3.9% verified defect rate.

A portfolio review that tests for only one of them will overlook the other. The remedies live in different places, too. Undoing narrowness means different filing and prosecution choices, made years before grant. The defect flags are cheaper, because four of the six are pattern-level constructions (a result-only whereby, a bare "adapted to," a closed transition) that a pre-filing checklist catches in a single read of claim 1.

---

## 7. Methodology and Scope

**Population.** US B1/B2 utility grants, 2025-06-01 to 2026-04-21 (the latest grant in the public dataset at extraction), primary CPC classification in sections B, F, G, H or subclasses A61B/A61F/A61M; 235,577 patents; source: Google Patents Public Data on BigQuery. An English-claims-text guard drops zero patents in this window. "Broadest claim" means the independent claim with the fewest words. Parser validation: two-way structural check across the census plus a 200-claim blind semantic re-read by a second model (199/200; the single miss documented, error direction conservative).

**Benchmark.** 9,873 U.S. utility patents asserted in district-court litigation 2020 to 2025, assembled from public court records (CourtListener); 29,115 independent claims parsed with the same pipeline. Grant-to-assertion gap across the benchmark: median 6.3 years, interquartile range 2.6 to 10.8, with 29% asserted ten or more years after grant. Overall p50/p90/p95 = 159/318/392 words. Each asserted patent is assigned one of nine technology areas from its primary CPC (the Section 2 table); the same deterministic mapping is applied to every corpus patent, and every corpus patent maps to exactly one area. Per-area p90s (the flag lines) run 265 to 462 words; per-area medians 140 to 213. A cross-segmentation by asserting party's industry (assigned per asserter from the court records) is published as a consistency check: medians 152 to 235, p90s 280 to 552.

**Flags and numbers.** A patent is flagged when its broadest claim exceeds the asserted p90 of its technology area (265–462 words; Section 2 table) or an independent claim carries a defect flag: verified-unsupported negative limitation, no-weight whereby, adapted-to, or closed transition (chemistry-clean subset). Every pattern screen was adjudicated against the controlling cases on about 100 hash-drawn hits in two same-model passes (Claude Opus 4.8; a test-retest check rather than an independent replication), with per-claim verdicts published. **All rates in this report are single corrected figures**: each screen's raw hit rate multiplied by its audited precision, taking the harsher of the two passes (whereby 0.59, adapted-to 0.49 including construction-dependent hits, closed 0.16). The negative-limitation figure counts only individually adjudicated unsupported patents. The whereby precision was subsequently replicated at scale: a second model (Claude Sonnet 5) adjudicated a non-overlapping 1,000 whereby-flagged claims and measured 62.2% true no-weight clauses, slightly above the 59% used, so the published correction is a conservative floor. Before correction, the raw screen union is 14.5%; the corrected headline is 12.6% (10.9 narrowness points, exact, plus corrected defect points, overlap deduplicated patent by patent). The four retired screens are described below.

**Retired screens.** Four screens did not survive false-positive review and were not kept, all published with their audit samples. Mixed apparatus-and-method claims (_IPXL Holdings_): 98 of 100 audited hits proved to be lawful capability language under _MasterMine v. Microsoft_. Exemplary claim language ("such as," "preferably"), a genuine MPEP 2173.05(d) category: audited at around 35% precision, too noisy to publish. Trademarks as claim terms: almost all of the audited hits were definite standards marks (Bluetooth®, Wi-Fi®). And result-shaped "wherein" clauses ("wherein … is achieved," "wherein … results in"): the same no-weight risk can in principle hide behind _wherein_, so we screened for it and found it in 1.0% of patents. But two adjudication passes (5/12/83 and 6/12/82 true/defensible/false-positive on the same 100 hash-drawn hits) agreed that at least 94% of those hits are false positives, because wherein clauses are presumptively limiting (_Griffin v. Bertina_; _Allergan v. Sandoz_) and the flagged constructions overwhelmingly turn out to be genuine limitations. The whereby figure therefore stands as the floor for the no-weight-clause property.

**Negative limitations.** All 1,854 presence-flagged patents joined to their full specifications; excluded terms extracted from claims and searched with context windows. Tier 1 (explicit exclusion language, n=836) audited at 90% precision (n=80). Tier 2 (term present, no explicit language, n=621) fully adjudicated per patent: 250 supported / 368 unsupported / 3 unclear. Tier 3 (term absent verbatim, n=397) audited by full-record review (n=80): 6.25% genuine silence, remainder wording misses. The headline counts only the 368 individually adjudicated unsupported patents; a presence-only screen would have overstated the defect by roughly a factor of four.

**Unsupported claim terms.** Census text screen (stemmed content words of the broadest claim vs. full specification, corpus-frequency stoplist) retired after a 100-hit audit measured 2% precision; published with the retired screens. The property was instead measured on 1,160 randomly drawn patents in two rounds: 160 (Claude Opus 4.8: 1 unsupported / 157 supported / 2 unclear) and a non-overlapping 1,000 (Claude Sonnet 5 first pass, then adversarial re-audit of all 19 candidate hits by Claude Fable 5 under the same support standard: 6 confirmed / 13 refuted). Both rounds independently measured 0.6%. Method: 3 to 5 substantive limiting terms per broadest claim, each checked against the specification with synonyms and paraphrase counting as support. Pooled: 7 of 1,158 decided (0.6%; Wilson 95% CI 0.3 to 1.2%); per-patent verdicts and audit rationales published. Sample-measured, and therefore not part of the headline.

**Divided infringement.** 1,500 independent method claims drawn by deterministic hash from 147,530, in two rounds: 500 (Claude Opus 4.8: 8 clear / 12 borderline) and a non-overlapping 1,000 (Claude Sonnet 5: 11 clear / 21 borderline), a cross-model replication with consistent rates (1.6% vs 1.1% clear). Adjudicated against _BMC/Akamai_, clear cases only; pooled 19 clear / 33 borderline; Wilson 95% CI; per-claim verdicts published.

**Company figures.** All company figures are precision-corrected, on the same basis as the headline. The correction matters most where a house drafting style concentrates hits: one telecom-equipment maker's _"whereby the device is operative to: …"_ construction fires the raw whereby screen on 14.5% of its patents, more than any other large filer, yet 93% of its flagged claims that landed in the 1,000-claim review proved to be false positives, leaving a verified whereby rate closer to 1%. Flag rate = expected verified flags per 100 patents: narrowness flags (each patent against its own technology area's line) and individually verified negative limitations count exactly; whereby, adapted-to, and closed-transition screen hits are weighted by their audited precisions (0.59 / 0.49 / 0.16). The scatter's defect axis is the corrected probability that a patent carries at least one true defect flag. Because a single patent can carry more than one flag, a flag rate can slightly exceed the share of patents flagged. Companies aggregate subsidiaries under published name-mapping rules; separately listed affiliates excluded; 140+ grants required for ranking. Era-drift figures use claim 1 on a 2% per-year sample. All pipeline SQL, audit samples, per-claim verdicts, benchmark export, and figure code are published with the study. The full replication package is public, under an MIT license, at [github.com/arcprime-ip/patent-defect-audit](https://github.com/arcprime-ip/patent-defect-audit).

_We are sharing company-level findings privately. To request a review of your company's public filings, [contact us here](https://www.arcprime.com/demo)._
