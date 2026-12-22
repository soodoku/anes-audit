# 021 · The Democratic thermometer cites the Republican field

**Documentation error** · ANES cumulative release of February 5, 2026

From 1968 through 2012 VCF0424 cites the opposing candidate’s field. In 2004 V043038 reproduces 88 Kerry ratings while V043039 reproduces all 1,191. Keep the released scores and correct the citation.

[source_therm.csv](../../analysis/results/source_therm.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/021-presidential-sources/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`.
