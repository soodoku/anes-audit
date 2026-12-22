# 001 · Missing VP ratings become strong Democratic scores

**Coding error** · ANES cumulative release of February 5, 2026

Use both 0–97 ratings to compute the index. A missing input requires 998 or 999. Case 4 has Biden 98 and Palin 75, yet VCF0415 is 98. Dropping every 98 or 99 would also drop 34 genuine scores. The weighted mean falls from 64.12 to 50.72 when both ratings are required.

[0415.csv](../../analysis/results/0415.csv) · [impact.csv](../../analysis/results/impact.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/001-vp-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
