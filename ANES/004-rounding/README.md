# 004 · Six indexes round half points to even

**Coding discrepancy** · ANES cumulative release of February 5, 2026

In 2020 the published half-up rule differs from the released scores in 14,590 cells. For each disagreement, compare rounding to the nearest even integer with rounding a half point up. The difference is one point per affected cell.

[indexes.csv](../../analysis/results/indexes.csv) · [0290.csv](../../analysis/results/0290.csv) · [0291.csv](../../analysis/results/0291.csv) · [0412.csv](../../analysis/results/0412.csv) · [0413.csv](../../analysis/results/0413.csv) · [0414.csv](../../analysis/results/0414.csv) · [0415.csv](../../analysis/results/0415.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/004-rounding/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
