# 013 · The same 245 people have missing values on 26 fields

**Eligibility lead** · 2024 · Cumulative, 26 fields and VCF0878

Each of 26 fields contains −1 for exactly the people whose adoption response is blank. The [study-to-cumulative comparison](../../analysis/results/adoption_source.csv) shows that the adoption field itself changes from −1 to blank.

| Counting rule | Result |
| --- | ---: |
| Count every −1 across 26 fields | 6,370 cells |
| Count distinct people affected | 245 people |
| Share of 5,521 interviews | 4.4% |

A program that drops only blanks leaves those 6,370 cells in place. Check sample eligibility before calling any of them refusals. [VCF0152](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=90) is one example.

[ANES cumulative codebook, February 2026, PDF page 388](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=388) · [minus_one.csv](../../analysis/results/minus_one.csv) · [adoption_source.csv](../../analysis/results/adoption_source.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/013-shared-missing/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
