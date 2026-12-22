# When a missing rating looks like strong support

In the [ANES cumulative file](https://electionstudies.org/data-center/anes-time-series-cumulative-data-file/) dated February 5, 2026, the 2008 vice-presidential index (VCF0415) assigns 736 people a score near the Democratic endpoint even though at least one rating is missing. Using the published valid range gives a weighted mean of 64.12. Requiring both ratings gives 50.72. This is the consequential error in this first pass.

## How to reproduce it

The [codebook, pp. 200–201](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=200) says to subtract the Republican rating from the Democratic rating, add 100, divide by two and round fractions up. The inputs run from 0 through 97. Codes 98 and 99 mean no usable rating. On the index, 98 and 99 are valid, and missing codes are 998 and 999.

| 2008 case | Biden VCF0425 | Palin VCF0427 | Published VCF0415 | Following the codebook |
|---:|---:|---:|---:|---:|
| 4 | 98 | 75 | 98 | 998 |
| 13 | 15 | 98 | 98 | 998 |
| 27 | 98 | 98 | 98 | 998 |
| 75 | 99 | 99 | 99 | 999 |

For all 736, the index matches the missing code on the companion average VCF0414 (700 at 98, 36 at 99). All 1,586 complete pairs reproduce exactly. **Keep the 34 complete pairs scoring 98 or 99.** Filter on the two inputs. The data establish the mismatch but do not identify the production code responsible.

| Measure in 2008 | Published valid range | Both ratings present |
|---|---:|---:|
| VP mean, unweighted | 68.29 | 54.47 |
| VP mean, weighted | 64.12 | 50.72 |
| VP above 50, weighted | 58.82% | 42.57% |
| Presidential mean, weighted | 53.76 | 53.10 |
| Presidential above 50, weighted | 50.29% | 49.56% |

Weights are VCF0009x (V080101). Directly comparing Biden and Palin ratings gives the same 42.57% among people rating both. The rest include ties and Palin leads. This describes respondents who supplied ratings. It cannot recover opinions among nonrespondents. The codebook includes interviews before candidate selection in code 99. The presidential version (VCF0413) has 51 unsupported scores. No other year with a published value has this particular problem in either index. See [effects](results/impact.csv) and [case records](results/0415.csv). Gender 0 pools the sample, 1 and 2 follow VCF0104. The 2012 x weight covers face-to-face interviews only.

## Other checks

* **Trust in 2008.** For VCF0656, 49 scores disagree and six cases with no scorable inputs get zero. Case 59 has codes 3, 1, 2, 9. The codebook gives (67 + 0 + 50) / 3 = 39. The published 29 follows from dividing by four. Counting every 9 as zero and excluding 0 reproduces all 2,101 published scores. This is an inferred rule. [Rows](results/0656.csv)
* **Rounding in 2020.** All six thermometer measures match rounding halves to the nearest even integer. The documented rule rounds halves up. That changes 14,590 cells by one point, counting multiple measures per person. Separately, four earlier party scores of 99 should be 98 under the formula. [Year-by-index counts](results/indexes.csv)
* **Coverage in 2024.** All nine derived variables are empty despite usable components, including 4,936 cases for efficacy. Treat this as incomplete coverage. ANES describes a [partial update](https://electionstudies.org/time-series-cumulative-data-file-updates-errata/). A mechanical calculation does not establish equivalent wording.
* **[1996 efficacy](https://www.gojiberries.io/small-warning-about-using-anes-cumulative-file/).** VCF0613 uses pre-election V960568 and VCF0609 uses [post-election V961244](https://electionstudies.org/1996-time-series-study-post-election-wave/). Of 1,712 scores, 186 use only the pre item and four only the post item. The mean falls from 38.30 to 37.57 requiring both. This changes the sample and still mixes waves. Substituting post item V961245 for V960568 changes 568 of 1,521 scores among respondents with all three answers. [The within-person comparison](results/timing.csv) holds sample composition fixed. [Counts](results/efficacy.csv)
* **[2004 education](https://www.gojiberries.io/coding-issues-in-the-anes-cumulative-file/).** All 1,212 cases match V043254 by pre-election ID under the documented categories. One 0 joins 37 ones, 264 fours join 120 fives, and 223 sixes and 139 sevens stay separate. The training category was unavailable in 1986–2008. A separate conflict in 1968 case 432 has VCF0140 = 9 and VCF0140a = 7. [Source comparison](results/source2004.csv)
* **[Rob Lytle’s discussion item](https://www.gojiberries.io/another-anes-goof-em-up-vcf0731/).** Only 1, 5, 8 and 9 occur among nonblank values. In 2004, 146 absent post responses and one refusal share code 9. Historical releases were not tested.

## Interviewer check

Following the endorsement and Pew Pakistan projects, I checked 14 candidate ratings (V720253–266) in 1972. One of 2,705 interviews lacks an interviewer ID. Among 2,704, every within-interviewer duplicate of the entire battery consists solely of missing codes. In sampling area 907, interviewer 57 has 147 of 322 ratings missing and interviewer 64 has 14 of 238 missing. This pair was selected after inspecting the results.

For a survey-wide test, I shuffled whole interviews within sampling area, pre-election form and education code, preserving interviewer workloads. Only 1,176 records could move between interviewers. I summed each interviewer-area group's squared total omissions divided by its size. Larger values indicate more concentration. None of 1,999 shuffles reached the observed value. The test assumes interchangeable assignments within those groups. Neighborhoods, respondent selection and other differences could violate that assumption. This warrants checking assignments and field records before attributing differences to interviewers. [Counts](results/interviewers.csv) · [Repeated patterns](results/repeats.csv)

## Scope and rerun

Run `make check` with R, haven, shasum and unzip. SHA256SUMS identifies the four local inputs in data/. The cumulative archive and 1972–76 files came from soodoku/stddev/data/anes, and the 2004 study from finite-sample/PartisanInferencePaper/data/raw/upstream. [Additional study files](reconstruction.md#inputs) came from mirrors. The [coverage grid](results/coverage.csv) counts stored values including numeric missing codes for 1,030 variables across 33 studies. All 73,745 year and case ID pairs are unique. Nine indexes received formula checks. Numeric case files list discrepancies and coverage gaps, including 2024. The published labels are retained in the original files. These checks cannot establish that an upstream response was recorded correctly.
