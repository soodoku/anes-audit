# 005 · Four identical rating pairs produce 99 instead of 98

**Coding discrepancy** · ANES cumulative release of February 5, 2026

For VCF0291 the party ratings 95 and 0 give (95 − 0 + 100) / 2 = 97.5. Rounding up gives 98. In four different elections the released score is 99.

[0291.csv](../../results/0291.csv) · [Background](../../findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/005-party-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
