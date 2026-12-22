# 004 · Six rating scores round half points differently from the instructions

**Coding discrepancy** · 2020 · Cumulative VCF0290–91 and VCF0412–15

The instructions say to round fractions up. The released values agree with rounding to the nearest even integer. For example, case 200015 has party ratings of 0 and 85. Their mean is 42.5. The file gives 42 instead of 43.

| Rating pair | Averages one point low | Preference scores one point low |
| --- | ---: | ---: |
| Parties | 2,402 | 1,576 |
| Presidential candidates | 3,422 | 2,351 |
| Vice-presidential candidates | 2,977 | 1,862 |

The choice changes 14,590 cells. A person can appear in several columns. See the [party formula](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=117) and [vice-presidential formula](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=205).

[ANES cumulative codebook, February 2026, PDF page 203](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=203) · [indexes.csv](../../analysis/results/indexes.csv) · [0290.csv](../../analysis/results/0290.csv) · [0291.csv](../../analysis/results/0291.csv) · [0412.csv](../../analysis/results/0412.csv) · [0413.csv](../../analysis/results/0413.csv) · [0414.csv](../../analysis/results/0414.csv) · [0415.csv](../../analysis/results/0415.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/004-rounding/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
