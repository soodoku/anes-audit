# 015 · The release contains answers but leaves nine indexes empty

**Coverage gap** · 2024 · Cumulative, nine indexes

Selecting a published index can silently remove the entire 2024 wave. The component answers often suffice to calculate a score using earlier rules. ANES describes a [partial update](https://electionstudies.org/time-series-cumulative-data-file-updates-errata/).

| Measure | Published usable scores | Computable from available inputs |
| --- | ---: | ---: |
| External efficacy VCF0648 | 0 | 4,936 |
| Government responsiveness VCF0649 | 0 | 5,261 |
| Trust VCF0656 | 0 | 5,263 |

These counts show potential coverage. Verify wording before extending an older formula. See also [the trust index](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=305).

[ANES cumulative codebook, February 2026, PDF page 302](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=302) · [indexes.csv](../../analysis/results/indexes.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/015-index-coverage/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
