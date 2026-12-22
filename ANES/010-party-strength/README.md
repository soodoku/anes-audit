# 010 · Party identification and strength disagree

**Internal conflict** · ANES cumulative release of February 5, 2026

Collapsing VCF0301 into VCF0305 fails for 655 records spanning 1952–2004. Five have substantive values on both sides. In 1974 case 47 reports independent but receives the strongest partisan score.

[VCF0305_diff.csv](../../analysis/results/VCF0305_diff.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/010-party-strength/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
