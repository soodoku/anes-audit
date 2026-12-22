# 019 · Eight contact summaries conflict in Virginia’s 10th

**Routing lead** · ANES cumulative release of February 5, 2026

In 1994 zero reported contact types should map to VCF0948a = 5. Eight records instead have 0. Case 2649 reports contact in VCF0928. Verify district routing before recoding.

[contact.csv](../../results/contact.csv) · [Background](../../README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript cases/019-virginia-contact/check.R
```

To regenerate the underlying evidence first, see [inputs](../../README.md#running-and-extending-the-audit) and run `make check`.
