# 012 · Mixed-mode codes lack Stata labels

**Metadata gap** · ANES cumulative release of February 5, 2026

The 2024 PDF lists VCF0017 codes 6–9 for mixed interview modes. Stata leaves all four unlabeled, affecting 534 records. Preserve the codes when attaching labels.

[code_flags.csv](../../analysis/results/code_flags.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/012-mixed-mode/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
