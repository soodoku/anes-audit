# 003 · Two codes for “no answer” on ADHDKNOW

**Coding ambiguity.** In 2002, the question about knowledge of ADHD has 47 numeric threes and 12 Stata .n values sharing the label “no answer.” Standard missing-value exclusion leaves the 47 threes. The same item also distinguishes 267 numeric twos (“not sure/dont know”) from 14 .d values. Preserve both distinctions until the coding instructions establish how responses were assigned.

| Treatment of “no answer” | Left in analysis | Recorded numeric threes retained |
|---|---:|---:|
| Exclude Stata missing values | 1,367 | 47 |
| Also exclude numeric code 3 | 1,320 | 0 |

The difference is 3.4% of the first sample. Both rows keep numeric code 2. The [2002 Stata file](https://gss.norc.org/content/dam/gss/get-the-data/documents/stata/2002_stata.zip) stores these labels on ADHDKNOW.

[Counts](counts.csv) · [Check](check.R) · [Raw reconstruction](../studies/followup.R). Run `Rscript GSS/003-two-no-answer-codes/check.R`.
