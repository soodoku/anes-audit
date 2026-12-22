# 011 · Which third-party votes count?

**Open question** · ANES cumulative release of February 5, 2026

The cumulative codebooks restrict major third-party votes to four elections. Four Nader voters receive VCF0706 = 3 in 2004. VCF0704 contains 98 other votes in 2020 and 17 code 3 values in 2024. Confirm which parties qualify before harmonizing.

[third_party.csv](../../results/third_party.csv) · [Background](../../README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/011-third-party/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
