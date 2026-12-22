# ANES error catalog

Reproducible checks of the American National Election Studies. The cumulative file tested here is the [February 5, 2026 release](https://electionstudies.org/data-center/anes-time-series-cumulative-data-file/). See the [variable codebook](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf) and [official errata](https://electionstudies.org/time-series-cumulative-data-file-updates-errata/). This is an independent audit.

[Browse all 23 case folders](../ANES/) · [Planned checks](ROADMAP.md)

Each folder contains a README and a runnable R check. Run `make catalog` with base R to check the committed evidence without downloading survey data. For example, `Rscript ANES/022-house-incumbency/check.R` shows districts where ANES and FEC records disagree.

[Reconstruction and cross-survey methods](reconstruction.md) · [Interviewer reports](results/reports.md) · [Study coverage](results/source_roster.csv)

[Abrupt changes across surveys](results/changes.csv) · [2016 House races checked against FEC results](breaks.md)

## Discrepancies

| ID | Year and variable | What goes wrong | Evidence |
|---|---|---|---|
| [001](../ANES/001-vp-index/) | 2008 VCF0415 | Missing ratings yield 736 apparently pro-Democratic VP scores. The weighted mean falls from 64.12 to 50.72 requiring two ratings. Keep 34 genuine scores of 98 or 99. | [Reconstruction](findings.md) |
| [002](../ANES/002-presidential-index/) | 2008 VCF0413 | Same error in 51 presidential scores. | [Cases](results/0413.csv) |
| [003](../ANES/003-trust/) | 2008 VCF0656 | 49 trust scores differ and six people with no usable answers score zero. Counting code 9 as zero reproduces the file. | [Cases](results/0656.csv) |
| [004](../ANES/004-rounding/) | 2020 VCF0290–91, VCF0412–15 | Half points round to even instead of up in 14,590 cells. | [Counts](results/indexes.csv) |
| [005](../ANES/005-party-index/) | 1982, 1986, 1988, 1992 VCF0291 | Four party scores of 99 should equal 98 under the formula. | [Cases](results/0291.csv) |
| [006](../ANES/006-education-conflict/) | 1968 VCF0140, VCF0140a | Case 432 has missing education in one summary and an advanced degree in another. | [Row](results/education_conflicts.csv) |
| [007](../ANES/007-vp-sources/) | 2020 VCF0414–15 | The Sources lines cite presidential ratings. The VP ratings in Notes reproduce both variables in all 7,685 cases with four ratings. Presidential ratings match only 2,052 averages and 2,045 indexes. | [Test](results/vp_sources.csv) |
| [008](../ANES/008-adoption/) | 2024 VCF0878 | All 1,130 “no” responses use 2. The cumulative dictionary says 5. It also omits 2016 from Sources despite 4,270 records. | [Frequencies](results/adoption.csv) |
| [009](../ANES/009-ratings/) | 2024 VCF9201–02, VCF9207–08 | Eight ratings on 0–10 scales are 96, 97 or 98. Case 328663 has four 98s. [The original study](results/rating_sources.csv) contains all eight. Exclude them from scores. | [All five cases](results/rating_exceptions.csv) |
| [010](../ANES/010-party-strength/) | 1952–2004 VCF0305 | The documented collapse of VCF0301 fails 655 times. In 579 cases the input is missing, in 71 the output alone is missing, and in five both are substantive. In 1974 case 47 an independent becomes a strong partisan. | [Rows](results/VCF0305_diff.csv) |
| [011](../ANES/011-third-party/) | 2004, 2020, 2024 VCF0704, VCF0706 | The codebooks limit major third-party votes to four elections. VCF0706 includes four 2004 Nader voters, verified against V045026. VCF0704 includes 98 other votes in 2020 and 17 code 3s in 2024. The intended treatment needs clarification. | [Rows](results/third_party.csv) |
| [012](../ANES/012-mixed-mode/) | 2024 VCF0017 | Stata omits labels for 534 mixed-mode cases. PDF codes 6–9 describe the combinations. | [Flags](results/code_flags.csv) |
| [021](../ANES/021-presidential-sources/) | 1968–2012 VCF0424 | The codebook cites the Republican field for the Democratic rating in 12 elections. The correct field reproduces all 26,800 complete pairs. | [Annual results](results/source_therm.csv) |
| [022](../ANES/022-house-incumbency/) | 2016 V168516 and VCF0902–04 | ANES codes 2,632 respondents in 259 districts as having no incumbent running where the FEC identifies one. | [Districts](results/house2016.csv) |
| [023](../ANES/023-house-names/) | 2016 V168517, V168519 | Five incumbent surnames differ from FEC records across 36 interviews. | [Spellings](results/house_names.csv) |

### Another discrepancy in one district

**[019](../ANES/019-virginia-contact/)** In 1994 all eight disagreements between VCF0948 and VCF0948a occur in Virginia's 10th district. Zero contacts should map to 5 (no). Instead the summary is 0 (missing). Case 2649 even reports contact in VCF0928. The seven specific kinds of contact all have code 0. Check the district's routing before changing any record. [Eight rows](results/contact.csv)

### What a silent recode does

The [2024 study codebook, V241379](https://electionstudies.org/wp-content/uploads/2025/05/anes_timeseries_2024_userguidecodebook_20250430.pdf#page=157) assigns 2 to “no” on whether gay or lesbian couples should be allowed to adopt. The cumulative file retained that value. Its published yes/no codes are 1 and 5.

| Year | Yes (1) | Code 2 | No (5) | Yes using 1 and 5 | Yes using the year's codes |
|---|---:|---:|---:|---:|---:|
| 2020 | 6,554 | 0 | 1,598 | 80.4% | 80.4% |
| 2024 | 4,041 | 1,130 | 0 | 100% | 78.1% |

These are unweighted percentages among substantive responses. The source codebook supports the interpretation of 2. [The respondent match](results/adoption_source.csv) confirms all 1,130 no answers and all 4,041 yes answers.

## Leads and historical reports

* **[013](../ANES/013-shared-missing/)** Exactly the same 245 people have -1 on [26 variables](results/minus_one.csv) and a blank adoption item in 2024. Check sample eligibility before treating the pattern as item refusal. Other undocumented values include -9 on VCF0107 (28), -4 and -2 on VCF0871 (five total).
* **[014](../ANES/014-efficacy/)** [1996 efficacy](findings.md#other-checks) still joins a pre-election response to a post-election response. Using V961245 raises the mean from 37.56 to 41.07 for the [same 1,521 people](results/timing_means.csv).
* **[015](../ANES/015-index-coverage/)** Nine derived indexes have [2024 coverage gaps](results/indexes.csv). Check release scope before concluding an error.
* **[016](../ANES/016-education-2004/)** and **[017](../ANES/017-political-discussion/)** [2004 education and political discussion](findings.md#other-checks) no longer exhibit the reported problems. Historical versions remain untested.
* **[018](../ANES/018-interviewer-influence/)** [Interviewer diagnostics](interviewers.md) cover 1972, 1974, 1976 and 2004. Differences in assignments can produce large shifts.

**[020](../ANES/020-website-checklist/)** The existing [2012 media audit](media2012/README.md) found 453 coded refusals among 1,947 eligible web interviews for the website checklist. The explicit none option was unavailable in all 1,947. Treat this as a routing question. Run it separately with `make -C analysis/media2012 check` using the adjacent replication project.

## Running and extending the audit

Install readxl and run `make fetch-fec` once for [the House audit](breaks.md). Run `make extended` for both the original audit and the new source and survey tests. See [additional inputs](reconstruction.md#inputs).

Put the four files identified in [SHA256SUMS](SHA256SUMS) in data/. Run `make check` with R, haven, Poppler's pdftotext, unzip and shasum. See [input provenance](findings.md#scope-and-rerun). The raw data stay local. [cdf.R](cdf.R) reads the Stata member of the ZIP into memory without saving an extracted copy. All CSV outputs are regenerable.

1. [screen.R](screen.R) matches PDF headings to Stata variables. [Coverage](results/dictionary_coverage.csv) distinguishes variables with enumerable PDF codes from ranges and unparsed definitions. [Observed codes](results/observed_codes.csv) covers numeric fields with at most 150 distinct stored values. In the PDF and Stata columns, NA means no usable list. A code without a Stata label can be a valid interior point.
2. Inspect [exceptions](results/code_flags.csv), [absent codes](results/absent_codes.csv), [source years](results/source_year_flags.csv), and [disappearing categories](results/vanished.csv). The last requires at least 20 occurrences in each neighboring active wave. The exception queue includes values outside parsed PDF lists and up to four unlabeled values per variable-year. Source lists can be partial. These are leads. For example, 1986 VCF0148a loses four categories because the follow-up question was omitted.
3. [consistency.R](consistency.R) compares summaries with their inputs. [Counts](results/consistency.csv) report denominators including zero tests. [audit.R](audit.R) rebuilds nine indexes. [verify.R](verify.R) tests alternative formulas.
4. Give each verified finding a stable ID, release, year, variable, expected rule, observed result and link to evidence. Add a failing example or a check for the discrepancy. Preserve the original entry when a later release fixes it and record the first release checked.
