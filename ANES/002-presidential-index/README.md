# 002 · Missing presidential ratings push the Democratic share above half

**Coding error** · 2008 · Cumulative VCF0413

The presidential preference score treats 51 missing ratings as scores near the Democratic end. Case 29 has no usable Obama rating (98) and gives McCain 60. The file assigns a preference of 98. The rule requires a missing score.

| 2008 sample | People | Weighted mean | Above neutral, weighted % |
| --- | ---: | ---: | ---: |
| Published valid range | 2,322 | 53.76 | 50.29% |
| Both ratings present | 2,271 | 53.10 | 49.56% |

Requiring two ratings changes which side of 50% the estimate falls on. These are thermometer preferences, not vote shares. [Weighted estimates](../../analysis/results/impact.csv).

[ANES cumulative codebook, February 2026, PDF page 204](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=204) · [0413.csv](../../analysis/results/0413.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/002-presidential-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
