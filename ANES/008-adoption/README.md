# 008 · The code for no changes from 5 to 2

**Documentation error** · ANES cumulative release of February 5, 2026

The 2024 study uses V241379 = 2 for no. VCF0878 retains 2 while the cumulative dictionary gives 5. Using only 1 and 5 gives 100% support for adoption by gay or lesbian couples. Including the 1,130 no answers gives 78.1% among substantive responses.

[adoption_source.csv](../../analysis/results/adoption_source.csv) · [adoption.csv](../../analysis/results/adoption.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/008-adoption/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
