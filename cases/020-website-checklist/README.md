# 020 · Web respondents lacked a none option

**Routing lead** · 2012 ANES media replication

In the 2012 website checklist, 453 of 1,947 eligible web respondents were coded as refusals. None of the web respondents had the explicit none option. The face-to-face group had it. The comparison cannot tell us how many refusals meant none.

[media2012/results/batteries.csv](../../media2012/results/batteries.csv) · [Background](../../media2012/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/020-website-checklist/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make -C media2012 check`.
