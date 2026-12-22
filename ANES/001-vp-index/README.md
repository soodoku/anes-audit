# 001 · Missing ratings become strong Democratic preferences

**Coding error** · 2008 · Cumulative VCF0415

ANES asks people to rate the two vice-presidential candidates. On those questions, 98 and 99 mean the rating is missing. On the combined score they mean an unusually strong Democratic preference. The combined score reserves 998 and 999 for missing answers.

Case 4 has Biden 98 and Palin 75. ANES reports a preference of 98 where the rule requires 998. The same problem affects 736 interviews. Keep the 34 genuine scores of 98 or 99 from complete pairs.

| 2008 sample | People | Weighted mean | Above neutral, weighted % |
| --- | ---: | ---: | ---: |
| Published valid range | 2,322 | 64.12 | 58.82% |
| Both ratings present | 1,586 | 50.72 | 42.57% |

The apparent majority above neutral disappears. The restriction also changes who contributes, so the second row describes people who rated both candidates. [Input codes](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=207) and [weighted estimates](../../analysis/results/impact.csv).

[ANES cumulative codebook, February 2026, PDF page 205](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=205) · [0415.csv](../../analysis/results/0415.csv) · [impact.csv](../../analysis/results/impact.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/001-vp-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
