# 014 · External efficacy mixes pre-election and post-election answers

**Measurement issue** · ANES cumulative release of February 5, 2026

VCF0648 in 1996 uses V960568 from before the election with V961244 from afterward. Replacing V960568 with post-election V961245 increases the mean from 37.56 to 41.07 for 1,521 people. This comparison cannot isolate why their answers changed.

[timing.csv](../../results/timing.csv) · [timing_means.csv](../../results/timing_means.csv) · [efficacy.csv](../../results/efficacy.csv) · [Background](../../reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/014-efficacy/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
