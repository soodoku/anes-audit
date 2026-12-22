# 005 · Four identical pairs of party ratings produce 99 instead of 98

**Coding error** · 1982, 1986, 1988, 1992 · Cumulative VCF0291

Subtract the Republican rating from the Democratic rating, add 100 and divide by two. Ratings of 95 and 0 give 97.5. The instructions round that to 98. All four records below are one point too high.

| Year and case | Released | Rebuilt |
| --- | ---: | ---: |
| 1982 · 3370 | 99 | 98 |
| 1986 · 1133 | 99 | 98 |
| 1988 · 1401 | 99 | 98 |
| 1992 · 518 | 99 | 98 |

A count of maximum scores includes four extra observations. Both inputs are valid, so a missing-value filter would leave them in.

[ANES cumulative codebook, February 2026, PDF page 117](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=117) · [0291.csv](../../analysis/results/0291.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/005-party-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
