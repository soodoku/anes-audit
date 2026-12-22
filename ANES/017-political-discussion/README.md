# 017 · Undocumented discussion codes 6 and 7 no longer appear

**Historical report cleared** · 1984–2020 · Cumulative VCF0731, 2004 study V045153

[Rob Lytle’s finding](https://www.gojiberries.io/another-anes-goof-em-up-vcf0731/) concerned whether people discuss politics with family or friends. The current file uses only the four listed codes. There is still an important limit to interpreting code 9.

| Interpretation of 2004 code 9 | People |
| --- | ---: |
| All records assigned 9 | 147 |
| Absent study response | 146 |
| Recorded refusal | 1 |

Counting all 147 as refusals overstates recorded refusals by 146. See the [2004 source comparison](../../analysis/results/source2004.csv). The historical release remains untested.

[ANES cumulative codebook, February 2026, PDF page 331](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=331) · [VCF0731.csv](../../analysis/results/VCF0731.csv) · [source2004.csv](../../analysis/results/source2004.csv) · [Background](../../analysis/findings.md)

## Reproduce

From the repository root, check the published tables with base R.

```sh
Rscript ANES/017-political-discussion/check.R
```

To regenerate the underlying evidence first, see [inputs](../../analysis/README.md#running-and-extending-the-audit) and run `make check`.
