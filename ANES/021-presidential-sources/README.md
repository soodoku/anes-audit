# 021 · The Democratic rating cites the Republican candidate in 12 elections

**Documentation error** · 1968–2012 · Cumulative VCF0424

The listed source for the Democratic candidate’s rating points to the Republican candidate. In 2004 the book points to V043038 (Bush) instead of V043039 (Kerry). We capped later study ratings at 97 as the cumulative definition requires.

| Which source reproduces the Democratic rating? | 2004 matches | Matches across 12 elections |
| --- | ---: | ---: |
| Republican field in Sources | 88 of 1,191 | 2,825 of 26,800 |
| Democratic field | 1,191 of 1,191 | 26,800 of 26,800 |

Following the printed source list gives 23,975 wrong reconstructions across complete pairs. The released Democratic scores agree with the [candidate-specific study fields](../../analysis/candidates.csv).

[ANES cumulative codebook, February 2026, PDF page 206](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=206) · [source_therm.csv](../../analysis/results/source_therm.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/021-presidential-sources/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`.
