# 003 · People who answered none of the trust questions receive zero

**Coding error** · 2008 · Cumulative VCF0656

The trust score should average only valid answers. A zero means the least trust possible. Case 1756 has four missing codes of 9 but receives zero instead of 999. Counting 9 as zero reproduces the released scores, although we cannot see the production code.

| Example | Published score | Using valid answers |
| --- | ---: | ---: |
| Case 59, one missing answer | 29 | 39 |
| Case 1756, four missing answers | 0 | Missing |

Six people with no usable answers receive zero. Among the other 49 discrepancies the published score averages 20.31 points below the reconstruction.

[ANES cumulative codebook, February 2026, PDF page 305](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=305) · [0656.csv](../../analysis/results/0656.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/003-trust/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
