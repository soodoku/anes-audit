# 023 · Five candidate surnames differ from election records

**Spelling discrepancy** · 2016 · Study V168517 and V168519

The [FEC’s House results](https://www.fec.gov/resources/cms-content/documents/federalelections2016.xlsx) and the [2016 ANES candidate fields](https://electionstudies.org/data-center/2016-time-series-study/) spell five surnames differently within districts already flagged for incumbency. An exact surname match would miss these records.

| District | FEC | ANES | Interviews |
| --- | ---: | ---: | ---: |
| CT 5 | Esty | Etsy | 10 |
| FL 16 | Buchanan | Buchanon | 8 |
| MN 4 | McCollum | McCollom | 8 |
| NY 9 | Clarke | Clark | 2 |
| PA 9 | Shuster | Schuster | 8 |

Matching by party and surname corroborates 2,596 of 2,632 records. The 36 remaining interviews account for all five discrepancies. The [incumbency check](../022-house-incumbency/) uses state and district independently of spelling.

[house_names.csv](../../analysis/results/house_names.csv) · [house2016.csv](../../analysis/results/house2016.csv) · [Background](../../analysis/breaks.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/023-house-names/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make changes`.
