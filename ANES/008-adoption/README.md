# 008 · The dictionary sends all 1,130 no answers to the wrong code

**Documentation error** · 2024 · Cumulative VCF0878 and study V241379

The question asks whether gay or lesbian couples should be allowed to adopt children. The cumulative dictionary says 1 means yes and 5 means no. The [2024 study, V241379](https://electionstudies.org/wp-content/uploads/2025/05/anes_timeseries_2024_userguidecodebook_20250430.pdf#page=157) uses 2 for no. The cumulative file retains every one of those twos.

| Codes counted in 2024 | Yes | No | Unweighted yes share |
| --- | ---: | ---: | ---: |
| 1 and 5 | 4,041 | 0 | 100.0% |
| 1 and 2 | 4,041 | 1,130 | 78.1% |

Using the cumulative dictionary alone overstates support by 21.9 percentage points among substantive responses.

[ANES cumulative codebook, February 2026, PDF page 388](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=388) · [adoption_source.csv](../../analysis/results/adoption_source.csv) · [adoption.csv](../../analysis/results/adoption.csv) · [Background](../../analysis/reconstruction.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/008-adoption/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make sources`. Run `make check` for the cumulative summary tables.
