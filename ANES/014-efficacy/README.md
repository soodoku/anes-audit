# 014 · A two-question score mixes pre-election and post-election answers

**Measurement issue** · 1996 · Cumulative VCF0648 and study V960568, V961244–45

The score measures whether people think officials care and ordinary citizens have a say. ANES uses the pre-election answer about having a say even though it asked that question again after the election. Of 1,712 published scores, 186 rely entirely on that pre-election answer.

| Same 1,521 people with all three answers | Mean out of 100 |
| --- | ---: |
| Published combination of waves | 37.56 |
| Both answers after the election | 41.07 |

Substituting V961245 for V960568 changes 568 scores. Of those, 342 rise and 226 fall. This isolates the choice of answer, not the cause of the change. [Original report](https://www.gojiberries.io/small-warning-about-using-anes-cumulative-file/) and [post-election study](https://electionstudies.org/1996-time-series-study-post-election-wave/).

[ANES cumulative codebook, February 2026, PDF page 302](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=302) · [timing.csv](../../analysis/results/timing.csv) · [timing_means.csv](../../analysis/results/timing_means.csv) · [efficacy.csv](../../analysis/results/efficacy.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/014-efficacy/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
