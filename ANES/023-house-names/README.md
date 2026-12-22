# 023 · Five incumbent surnames differ from FEC records

**Spelling discrepancy** · ANES cumulative release of February 5, 2026

In 2016 the candidate fields V168517 and V168519 differ from FEC surnames in five districts covering 36 interviews. For example, Connecticut 5 lists Elizabeth H. Etsy for Elizabeth Esty. Compare names after matching the district and party. Name differences do not determine the incumbency count.

[house_names.csv](../../analysis/results/house_names.csv) · [house2016.csv](../../analysis/results/house2016.csv) · [Background](../../analysis/breaks.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/023-house-names/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make changes`.
