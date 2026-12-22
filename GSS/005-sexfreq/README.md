# 005 · Why reports of no sex collapse in 2012

The GSS normally asks about both the number of sexual partners and the frequency of sex in the past year. In 2012 it skipped the frequency question for everyone reporting zero partners. Dropping missing answers removes exactly the people most likely to answer “not at all.”

The [NORC codebook, printed page 2800, SEXFREQ remarks](https://gss.norc.org/content/dam/gss/get-documentation/pdf/codebook/GSS_Codebook.pdf#page=2810) documents the one-year change. The [annual files](../studies/urls.txt) confirm it. All 405 zero-partner records in 2012 have the Stata inapplicable tag .i for SEXFREQ. Another 238 records have .i on both items. We leave those out.

| All adults | Zero partners | Of those, skipped (.i) | Never / frequency answers | Weighted never | If documented skips mean never |
|---|---:|---:|---:|---:|---:|
| 2010 | 427 | 0 | 440 / 1,752 | 20.67% | 20.67% |
| 2012 | 405 | 405 | 35 / 1,196 | 3.10% | 23.08% |
| 2014 | 537 | 0 | 571 / 2,223 | 22.32% | 22.32% |

The last column counts 440 of 1,601 in 2012 before weighting by WTSSALL. This is an assumption. In both 2010 and 2014, 29 people who reported zero partners also reported some sex. In 2012 all 35 observed “never” answers come from people reporting one or more partners. No recode can recover what the skipped respondents would have said.

[Counts by year and age group](counts.csv) · [What this means for the Washington Post story](../../analysis/press/#gss) · [Input versions](../studies/)

Run `Rscript GSS/005-sexfreq/rebuild.R` from the root with the annual files, then `Rscript GSS/005-sexfreq/check.R`.
