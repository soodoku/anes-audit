# 003 · Trust scores for people without usable answers

**Coding discrepancy** · ANES cumulative release of February 5, 2026

The 2008 trust index VCF0656 should average usable items. Case 59 scores 29 instead of 39. Forty-nine comparable scores differ, and six respondents with no usable answers receive zero. Treating code 9 as zero reproduces the pattern.

[0656.csv](../../analysis/results/0656.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/003-trust/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
