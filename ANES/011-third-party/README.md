# 011 · Votes outside the listed elections get the major third-party code

**Open question** · 2004, 2020, 2024 · Cumulative VCF0704 and VCF0706

ANES reserves code 3 for Wallace in 1968, Anderson in 1980 and Perot in 1992 and 1996. Yet four 2004 Nader voters receive 3 in [VCF0706](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=311). In 2020 the two summaries classify 98 votes differently.

| Year | Field with code 3 | Votes counted as major third party |
| --- | ---: | ---: |
| 2004 | VCF0706 | 4 |
| 2020 | VCF0704 | 98 |
| 2024 | VCF0704 | 17 |

In 2020 those 98 records have code 4 (other) in VCF0706. Document which definition you use. The intended classification of the 2024 votes needs clarification.

[ANES cumulative codebook, February 2026, PDF page 309](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=309) · [third_party.csv](../../analysis/results/third_party.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/011-third-party/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
