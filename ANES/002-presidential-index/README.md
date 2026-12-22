# 002 · Missing presidential ratings become valid scores

**Coding error** · ANES cumulative release of February 5, 2026

In 2008, 51 VCF0413 values look like valid preferences despite missing inputs. For example, case 29 has 98 and 60 on the two thermometers and receives 98 on the index. Require both inputs to be in 0–97.

[0413.csv](../../analysis/results/0413.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/002-presidential-index/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
