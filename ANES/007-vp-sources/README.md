# 007 · The source list points to presidential candidates for two vice-presidential measures

**Documentation error** · 2020 · Cumulative VCF0414–15

The source list points to the presidential nominees (VCF0424 and VCF0426). The notes specify their running mates (VCF0425 and VCF0427). We tried both pairs among the same 7,685 people who rated all four candidates.

| Reconstruction | Average matches | Preference score matches |
| --- | ---: | ---: |
| Presidential ratings in Sources | 2,052 | 2,045 |
| Vice-presidential ratings in Notes | 7,685 | 7,685 |

Following the source list misses 5,633 averages and 5,640 preference scores. Keep the released measures and use the running mates when reconstructing them. See also [VCF0414](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=204).

[ANES cumulative codebook, February 2026, PDF page 205](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=205) · [vp_sources.csv](../../analysis/results/vp_sources.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/007-vp-sources/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
