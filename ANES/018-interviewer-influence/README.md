# 018 · Selecting the three most influential interviewers

**Diagnostic** · ANES cumulative release of February 5, 2026

In the 2004 candidate comparison the selected shift is 2.15 points. Selecting three interviewers again in each shuffle gives a median of 2.22. The observed shift is ordinary under interchangeable assignments within area. See the separate interviewer reports for missingness and duration.

[selection.csv](../../analysis/results/selection.csv) · [influence.csv](../../analysis/results/influence.csv) · [Background](../../analysis/interviewers.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/018-interviewer-influence/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
