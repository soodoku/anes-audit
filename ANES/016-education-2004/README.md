# 016 · Advanced degrees remain distinct in 2004

**Historical report cleared** · ANES cumulative release of February 5, 2026

Apply the documented V043254 recode to VCF0140a. All 1,212 records agree, including separate categories for 223 sixes and 139 sevens. This checks the current release only.

[source2004.csv](../../analysis/results/source2004.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/016-education-2004/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
