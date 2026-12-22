# 020 · Web respondents lacked a none option

**Routing lead** · 2012 ANES media replication

In the 2012 website checklist, 453 of 1,947 eligible web respondents were coded as refusals. None of the web respondents had the explicit none option. The face-to-face group had it. The comparison cannot tell us how many refusals meant none.

[media2012/results/batteries.csv](../../analysis/media2012/results/batteries.csv) · [Background](../../analysis/media2012/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/020-website-checklist/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make -C analysis/media2012 check`.
