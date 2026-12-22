# 012 · Stata leaves four interview-mode codes unlabeled

**Metadata gap** · 2024 · Cumulative VCF0017

The PDF describes four ways respondents switched interview mode between waves. Stata stores the codes without the corresponding value labels. An analysis limited to labeled modes would drop 534 interviews.

| Code | Before → after election | Records |
| --- | ---: | ---: |
| 6 | In person → video | 341 |
| 7 | In person → telephone | 174 |
| 8 | Telephone → in person | 16 |
| 9 | Telephone → video | 3 |

Those interviews account for 9.7% of the 5,521 records in 2024. Attach the PDF labels before comparing modes.

[ANES cumulative codebook, February 2026, PDF page 27](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=27) · [code_flags.csv](../../analysis/results/code_flags.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/012-mixed-mode/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
