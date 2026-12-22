# 022 · House incumbents are classified as absent in 259 districts

**External conflict** · 2016 · Study V168516 and cumulative VCF0902–04

ANES says nobody was running for reelection in districts where the [FEC House results](https://www.fec.gov/resources/cms-content/documents/federalelections2016.xlsx) identify an incumbent. For example, all 48 Kansas 4 records name Mike Pompeo but classify the seat as open. The error is already present in [study field V168516](https://electionstudies.org/wp-content/uploads/2018/12/anes_timeseries_2016_userguidecodebook.pdf#page=2211).

| Open-seat classification | Respondents | Share of all 4,270 |
| --- | ---: | ---: |
| As published | 3,082 | 72.18% |
| After setting aside 2,632 contradicted classifications | 450 | 10.54% |

The denominator stays fixed. The second row is a sensitivity calculation. We have not verified all 450 remaining classifications. The [district comparison](../../analysis/breaks.md) excludes a Kansas 1 write-in.

[ANES cumulative codebook, February 2026, PDF page 402](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=402) · [house2016.csv](../../analysis/results/house2016.csv) · [changes.csv](../../analysis/results/changes.csv) · [Background](../../analysis/breaks.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/022-house-incumbency/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make changes`. Run `make check` for the cumulative summary tables. Run `make surveys` before `make changes` to refresh the cross-survey trend inputs.
