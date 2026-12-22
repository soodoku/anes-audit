# 006 · Two education summaries disagree for case 432

**Internal conflict** · ANES cumulative release of February 5, 2026

In 1968 case 432 has VCF0140a = 7, an advanced degree. Collapsing the education categories should give VCF0140 = 6. The released value is 9, a missing code. The comparison alone cannot establish which answer is correct.

[education_conflicts.csv](../../analysis/results/education_conflicts.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/006-education-conflict/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
