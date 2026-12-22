# 018 · Removing three interviewers reverses a rating gap, as often happens by chance

**Diagnostic** · 2004 · Study V043038–051

People in the [2004 study](https://electionstudies.org/data-center/2004-time-series-study/) rated Bush and Kerry. Among 1,191 people who rated both, selecting the three interviewers whose removal raises Kerry’s relative score most can reverse the sign.

| Unweighted comparison | Kerry minus Bush |
| --- | ---: |
| All available pairs | −1.83 |
| After excluding the selected three | +0.31 |

The shift is 2.15 points before rounding. When we shuffle responses within sampling areas and repeat the selection, the median shift is 2.22 points. The upper-tail probability is 0.6495. The reversal alone provides little evidence of unusual conduct. [Method and results](../../analysis/interviewers.md).

[selection.csv](../../analysis/results/selection.csv) · [influence.csv](../../analysis/results/influence.csv) · [Background](../../analysis/interviewers.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/018-interviewer-influence/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
