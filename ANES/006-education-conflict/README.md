# 006 · An advanced degree disappears in the shorter education measure

**Internal conflict** · 1968 · Cumulative VCF0140 and VCF0140a

The seven-category education measure puts case 432 in the advanced-degree group. The [six-category definition](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=79) combines college and advanced degrees into code 6. Instead the shorter field contains 9.

| How case 432 is classified | Code | Counts as a graduate of college |
| --- | ---: | ---: |
| Seven-category record | 7 | Yes |
| Released six-category record | 9 | Excluded if missing |
| Six categories derived from seven | 6 | Yes |

The choice changes the usable sample by one. Establish the respondent’s actual schooling before choosing which field to correct.

[ANES cumulative codebook, February 2026, PDF page 80](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=80) · [education_conflicts.csv](../../analysis/results/education_conflicts.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/006-education-conflict/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
