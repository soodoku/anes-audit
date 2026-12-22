# 007 · The VP index cites presidential ratings

**Documentation error** · ANES cumulative release of February 5, 2026

The 2020 Sources lines for VCF0414 and VCF0415 point to presidential ratings. The VP fields in the Notes reproduce both scores for all 7,685 people with four ratings. Following Sources reproduces only 2,052 averages and 2,045 indexes.

[vp_sources.csv](../../analysis/results/vp_sources.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/007-vp-sources/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
