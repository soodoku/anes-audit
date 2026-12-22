# 022 · House incumbents classified as absent

**External conflict** · ANES cumulative release of February 5, 2026

The share coded open in VCF0903 jumps from 14.24% in 2012 to 72.18% in 2016 and falls to 9.31% in 2020. FEC records identify incumbents in 259 affected districts. V168516, VCF0902 and VCF0904 share the classification. Exclude the Kansas 1 write-in from the incumbent comparison.

[house2016.csv](../../analysis/results/house2016.csv) · [changes.csv](../../analysis/results/changes.csv) · [Background](../../analysis/breaks.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/022-house-incumbency/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make changes`. Run `make check` for the cumulative summary tables. Run `make surveys` before `make changes` to refresh the cross-survey trend inputs.
