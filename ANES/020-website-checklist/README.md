# 020 · The web checklist has 453 refusals and no recorded option for none

**Routing lead** · 2012 · Time Series, pre-election website checklist

The [questionnaire, pages 133–134](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_qnaire_pre.pdf#page=133) specifies a none option for web users. The [codebook, PDF pages 885–886](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_userguidecodebook.pdf#page=885) marks that field inapplicable for every web interview. The refusal field is labeled face-to-face only.

| Mode | Eligible | Recorded none | Recorded refusal |
| --- | ---: | ---: | ---: |
| Face-to-face | 827 | 96 | 9 (1.1%) |
| Web | 1,947 | 0 | 453 (23.3%) |

Deleting coded refusals removes almost a quarter of the eligible web group. These fields cannot tell us how many people meant none. We need the programmed instrument to determine what respondents saw.

[media2012/results/batteries.csv](../../analysis/media2012/results/batteries.csv) · [Background](../../analysis/media2012/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/020-website-checklist/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make -C analysis/media2012 check`.
