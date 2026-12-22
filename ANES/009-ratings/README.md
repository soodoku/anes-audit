# 009 · Values of 96–98 on four 0–10 scales

**Out of range** · ANES cumulative release of February 5, 2026

In 2024, eight ratings exceed 10 across VCF9201, VCF9202, VCF9207 and VCF9208. The study fields V242432–V242435 already contain these values. Case 328663 has four 98s. Exclude the invalid values from scores.

[rating_sources.csv](../../analysis/results/rating_sources.csv) · [rating_exceptions.csv](../../analysis/results/rating_exceptions.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/009-ratings/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
