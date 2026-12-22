# What survives a second calculation?

These are independent reconstructions with public files. The articles do not supply all the choices needed to identify the exact original calculation. Counts below are unweighted. Percentages use survey weights. Small gaps are descriptive and may reflect sampling error.

## Pew

[Zachary Keck in The Diplomat, August 2014](https://thediplomat.com/2014/08/in-pakistan-us-india-more-popular-than-extremist-groups/) reported that Pakistanis rated the US and India more favorably than al Qaeda and the Taliban. That ranking holds when every interview counts toward the denominator. **Among the 538 people who rated all four, al Qaeda ranks first.**

| Spring 2014 Pakistan | Favorable / all | Weighted, all | Among raters of each item | Among the same 538 |
|---|---:|---:|---:|---:|
| US Q15a | 156 / 1,203 | 13.92% | 19.11% | 19.52% |
| India Q15h | 149 / 1,203 | 12.58% | 15.03% | 12.53% |
| al Qaeda Q46b | 116 / 1,203 | 11.36% | 21.20% | 21.79% |
| Taliban Q46d | 84 / 1,203 | 8.20% | 12.21% | 12.25% |

Only 645 people rated al Qaeda, compared with 991 for India. Counting everyone measures how often people expressed approval. Restricting the sample to people who gave all four ratings selects a group willing to answer sensitive questions. Neither calculation tells us what silent respondents thought. In that group 97 approved of al Qaeda and 100 approved of the US. Weighting reverses even that close comparison.

[Pew's report, p. 9](https://www.pewresearch.org/wp-content/uploads/sites/2/2014/08/PG-2014-08-27_Pakistan-FINAL.pdf#page=10) gives 12% for al Qaeda. [The topline, Q46b](https://www.pewresearch.org/wp-content/uploads/sites/2/2014/08/PG-2014-08-27_Pakistan-Topline.pdf#page=7) reports rounded categories. Adding 2% and 10% gives 12%, while combining the underlying 1.68% and 9.67% before rounding gives 11% to the nearest point. We use the file's weight and codes 1–2 for favorable, 1–4 for a rating and 8–9 for no rating. [Results](pew.csv) · [Files](../../Pew/studies/) · [Related nonresponse evidence](../../Pew/001-pakistan/)

## GSS

[Christopher Ingraham in The Washington Post, March 2019](https://www.washingtonpost.com/business/2019/03/29/share-americans-not-having-sex-has-reached-record-high/) reported a near tripling among men under 30 who had no sex in the past year. **The frequency question reproduces that result. Counting zero partners gives roughly a doubling.** The difference survives restricting both measures to the same men within each year.

| Men 18–29, WTSSALL | 2008 | 2018 | Ratio |
|---|---:|---:|---:|
| SEXFREQ = 0 | 15/144 · 9.72% | 29/126 · 27.73% | 2.85 |
| PARTNERS = 0 | 20/147 · 13.09% | 28/127 · 27.05% | 2.07 |
| SEXFREQ = 0, both answered | 15/144 · 9.72% | 29/126 · 27.73% | 2.85 |
| PARTNERS = 0, both answered | 20/144 · 13.51% | 28/126 · 27.44% | 2.03 |

In 2008 five men reported zero partners and some sex. In 2018 none did. The article asks about frequency, so SEXFREQ is the closer measure. These are small samples of different people. The two measures provide a check on interpretation.

The article's overall record also holds among the 17 waves with both fields from 1989 through 2018. The highest weighted SEXFREQ zero share is 23.22% in 2018. Treating [405 documented skips in 2012](../../GSS/005-sexfreq/) as zero raises 2012 from 3.10% to 23.08%, only 0.14 percentage points behind. That ordering alone gives little evidence of a population record. We use the main SEXFREQ variable only, which covered one form in 1990. [NORC questionnaire notes](https://gss.norc.org/content/dam/gss/get-documentation/pdf/codebook/GSS_Codebook.pdf#page=2810) · [All waves](../../GSS/005-sexfreq/counts.csv) · [Young men](gss.csv) · [Files](../../GSS/studies/)

## ANES

[Derek Thompson in The Atlantic, February 2025 issue](https://www.theatlantic.com/magazine/archive/2025/02/american-loneliness-personality-politics/681091/) reported that the share of partisans giving the other party the coldest possible rating rose from 8% in 2000 to 40% in 2020. **Both figures reproduce when independents who lean toward a party are included.** The rise survives narrower definitions.

| Who counts | 2000 zeros / ratings | 2020 zeros / ratings |
|---|---:|---:|
| Include leaners | 127/1,528 · 8.37% | 2,882/7,201 · 39.99% |
| Democrats and Republicans only | 94/1,043 · 8.73% | 2,317/5,369 · 43.18% |
| Strong identifiers only | 72/569 · 11.77% | 1,920/3,658 · 52.84% |

Using the [ANES cumulative codebook](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf), Democrats (VCF0301 codes 1–2) rate Republicans (VCF0224) and Republicans (6–7) rate Democrats (VCF0218). Add 3 and 5 for leaners or keep only 1 and 7 for strong identifiers. Count exact zeros among codes 0–97 using VCF0009z. The [party index discrepancy](../../ANES/005-party-index/) cannot drive this result because we read the ratings directly. [Six elections](anes.csv) · [Files](../)

## Reproduce

Run `make press` at the root with R, haven, data.table and the linked survey files. [Rebuild](rebuild.R) writes one CSV per survey. The raw and weighted columns are percentages. Run `Rscript analysis/press/check.R` to check the reported contrasts from the published tables alone.
