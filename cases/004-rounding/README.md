# 004 · Six indexes round half points to even

**Coding discrepancy** · ANES cumulative release of February 5, 2026

In 2020 the published half-up rule differs from the released scores in 14,590 cells. For each disagreement, compare rounding to the nearest even integer with rounding a half point up. The difference is one point per affected cell.

[indexes.csv](../../results/indexes.csv) · [0290.csv](../../results/0290.csv) · [0291.csv](../../results/0291.csv) · [0412.csv](../../results/0412.csv) · [0413.csv](../../results/0413.csv) · [0414.csv](../../results/0414.csv) · [0415.csv](../../results/0415.csv) · [Background](../../findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/004-rounding/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
