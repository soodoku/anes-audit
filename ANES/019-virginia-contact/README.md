# 019 · Zero reported contacts becomes missing in one Virginia district

**Routing lead** · 1994 · Cumulative VCF0948 and VCF0948a

All eight conflicts are in Virginia’s 10th district. The [contact count](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=425) records zero specified contacts with the Democratic candidate. The yes/no summary codes all eight as missing even though zero ordinarily maps to no.

| Rule for these eight interviews | Counted as no contact | Excluded as missing |
| --- | ---: | ---: |
| Released summary | 0 | 8 |
| Collapse the recorded count | 8 | 0 |

Case 2649 says there was contact in VCF0928. None of the seven specific contact fields records one. Check routing before changing any answer.

[ANES cumulative codebook, February 2026, PDF page 426](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=426) · [contact.csv](../../analysis/results/contact.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/019-virginia-contact/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
