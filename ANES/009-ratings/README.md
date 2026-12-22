# 009 · Eight ratings exceed the maximum of 10

**Out of range** · 2024 · Study V242432–35 and cumulative VCF9201–02, VCF9207–08

Respondents rate parties and candidates on a 0–10 scale. Five records contain eight values from 96 to 98. The same numbers appear in the [individual study](https://electionstudies.org/data-center/2024-time-series-study/), so combining years did not introduce them.

| Case | Four stored ratings | Mean as stored | Mean using only 0–10 |
| --- | ---: | ---: | ---: |
| 328663 | 98, 98, 98, 98 | 98.00 | Undefined |
| 343910 | 5, 5, 97, 3 | 27.50 | 4.33 |

These illustrative row means show why a range check matters. Retain the original codes separately. See the [candidate scale](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=580).

[ANES cumulative codebook, February 2026, PDF page 577](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=577) · [rating_sources.csv](../../analysis/results/rating_sources.csv) · [rating_exceptions.csv](../../analysis/results/rating_exceptions.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/009-ratings/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
