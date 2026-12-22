# 010 · Party strength disagrees with party identification in 655 records

**Internal conflict** · 1952–2004 · Cumulative VCF0301 and VCF0305

The shorter measure should follow directly from party identification. A 4 on the original question means independent and maps to 1. In 1974 case 47 instead receives a 4 on the shorter scale, which means strong partisan.

| Disagreement | Records | Consequence of rebuilding |
| --- | ---: | ---: |
| Original response missing | 579 | Lose a reported strength |
| Only the strength is missing | 71 | Gain a usable strength |
| Both substantive but different | 5 | Change category |

Rebuilding mechanically reduces the number of usable scores by 508. Check for other source information before replacing them.

[ANES cumulative codebook, February 2026, PDF page 120](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=120) · [VCF0305_diff.csv](../../analysis/results/VCF0305_diff.csv) · [Background](../../analysis/README.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/010-party-strength/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
