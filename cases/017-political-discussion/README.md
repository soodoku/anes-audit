# 017 · Political discussion codes 6 and 7 are absent

**Historical report cleared** · ANES cumulative release of February 5, 2026

Rob Lytle reported undocumented values in VCF0731. The current file contains only 1, 5, 8 and 9 among stored responses. In 2004 the cumulative field combines 146 absent responses with one refusal at 9.

[VCF0731.csv](../../results/VCF0731.csv) · [source2004.csv](../../results/source2004.csv) · [Background](../../findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/017-political-discussion/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
