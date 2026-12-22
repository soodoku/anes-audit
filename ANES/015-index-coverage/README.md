# 015 · Nine 2024 indexes are empty

**Coverage gap** · ANES cumulative release of February 5, 2026

All nine audited indexes have usable components in 2024 but no valid scores. For VCF0648 the mechanical formula yields 4,936 scores. ANES describes a partial release. Verify question comparability before filling gaps.

[indexes.csv](../../analysis/results/indexes.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/015-index-coverage/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
