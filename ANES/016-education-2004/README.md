# 016 · The current file preserves advanced degrees

**Historical report cleared** · 2004 · Study V043254 and cumulative VCF0140a

The [original report](https://www.gojiberries.io/coding-issues-in-the-anes-cumulative-file/) raised a concern about education coding. We joined the [2004 study](https://electionstudies.org/data-center/2004-time-series-study/) to the cumulative file and applied the documented seven-category rule.

| Education | Original study | Current seven-category measure |
| --- | ---: | ---: |
| Bachelor’s degree | 223 | 223 |
| Advanced degree | 139 | 139 |
| All records matching after recoding | 1,212 | 1,212 |

The distinction is available in this release. Using the [six-category alternative](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=79) instead would combine these 362 people. Earlier releases were not tested.

[ANES cumulative codebook, February 2026, PDF page 80](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=80) · [source2004.csv](../../analysis/results/source2004.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/016-education-2004/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
