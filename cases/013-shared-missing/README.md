# 013 · The same 245 cases disappear together

**Eligibility lead** · ANES cumulative release of February 5, 2026

In 2024 the same respondents have −1 across 26 fields and a blank adoption answer. The study codes their adoption response −1 too. Check eligibility and mode before counting these as refusals.

[minus_one.csv](../../results/minus_one.csv) · [adoption_source.csv](../../results/adoption_source.csv) · [Background](../../README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/013-shared-missing/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
