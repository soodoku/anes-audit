# What the source files tell us

## 021. Two candidates, one citation

The [February 2026 codebook](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=202) gives the Republican candidate's field as the source for Democratic feeling thermometer VCF0424 for every presidential election from 1968 through 2012. In 2004 it points to V043038 (Bush). That reproduces only 88 of 1,191 complete Kerry ratings. V043039 (Kerry) reproduces all 1,191.

[Across the 12 elections](results/source_therm.csv), the published references reproduce 2,825 of 26,800 Democratic ratings. [Candidate-specific fields](candidates.csv) reproduce all 26,800 on both sides. This implicates the documentation. There is no reason here to swap the released scores. The citations agree from 2016 through 2024. We require valid ratings for both candidates in both files. Through 1976 only 0–97 count as valid. Later study ratings of 98–100 become 97 in the cumulative file.

## 014. What changes when both questions come from the post-election interview?

[The original report](https://www.gojiberries.io/small-warning-about-using-anes-cumulative-file/) concerns whether ordinary people have a say and whether officials care. We reproduced the entire 1996 VCF0648 field by averaging available answers to pre-election V960568 and post-election V961244. Responses 1–2 score 0, 3 scores 50, and 4–5 score 100. Of 1,712 scores, 186 rely solely on the pre-election item.

Keep V961244 fixed and substitute post-election V961245 for V960568. [Among 1,521 respondents with all three answers](results/timing_means.csv), the mean rises from 37.56 to 41.07. [342 move up and 226 move down](results/timing.csv). For example, 221 move from 0 to 100 on the repeated question, adding 50 points to their two-item score. Interview context, intervening events and repeat measurement could all contribute. Comparing the published 38.30 with the post-election complete-pair mean of 41.11 also changes the sample.

## Coverage and interpretation

[The roster](results/source_roster.csv) accounts for every cumulative study year. Match VCF0006 to a unique positive study ID within year. The 1968–2024 studies cover all 61,493 cumulative records. The 1956–60 panel covers 3,360 of 4,393, with checks limited to ID, sex and age. Separate files for 1948, 1952, 1954, 1962, 1964 and 1966 remain unavailable here. The [ANES archive](https://electionstudies.org/data-center/) returned HTTP 403 during automated retrieval. Mirror versions can differ from current releases.

[Parsed source lines](results/source_references.csv) supply candidate mappings. [Raw comparisons](results/source_checks.csv) cover 7,885 numeric variable-year pairs with 16,409,729 jointly observed values. 1,320 pairs agree everywhere including blank status with at least one comparable value. Numeric missing codes count as stored values. Differences often reflect deliberate recoding. A raw comparison cannot verify a multi-item formula. We test selected recodes separately in [sources.R](sources.R) and [audit.R](audit.R).

## Interviewer reports

The [reports](results/reports.md) draw on [profiles](results/survey_profiles.csv) and [tests](results/survey_tests.csv). An interviewer ID is specific to a survey and year. [Wave adapters](surveys.R) supply eligible responses to the same tests.

* **ANES** uses [14 sets of ratings](batteries.csv). The outcome is the mean of each respondent's available ratings. Unusable responses include nonrecognition. A dot in a sequence can have several meanings.
* **GSS** uses seven spending questions on form 1 of the 2006, 2008 and 2010 panel baselines. The outcome averages each person's fraction of answers saying too little. For interviewer 57 in 2008, [a separate check](results/gss_followup.csv) repeats the comparison on form 2 and on eight unrelated questions. The duration measure is capped at 30 and 200 minutes.
* **Pew Pakistan** uses [five ratings](pew.csv) from 2009–15. The outcome is the share unfavorable toward the US among those answering. The selective nonresponse test asks who skipped ratings of the Taliban, al Qaeda, the US, China and Iran while rating Nawaz Sharif. The denominator includes everyone in the group. [Pew trends](results/survey_trend.csv) use survey weights. Interviewer IDs are available here only in 2009 and 2010. Individual examples stay in local data/pew_examples_YEAR.csv.

Profiles and deletion estimates are unweighted. They require interviewer, area and sex information. The lower education groups are ANES VCF0110 codes 1–2, GSS through grade 12 and Pew education code 1. Unknown education has its own group. Each comparable interview gets the average of other interviewers' interviews in its area, sex and education group. Areas can be as broad as regions. The full and deletion means exclude people without a usable outcome.

For each measure subtract the group mean including the interviewer, sum each interviewer's deviations and divide by the square root of their comparable caseload. Compare absolute scores with the largest absolute score across all eligible interviewers after each of 1,999 random reallocations within groups. This preserves workloads and keeps responses together. Each measure requires two or more interviewers per group and at least ten comparable interviews per tested interviewer. Duration uses available minutes. The report gives medians for context and tests differences in means.

The reported probability is (1 + the number of equally or more extreme maxima) / 2,000. The search repeats in every shuffle. This adjusts for searching interviewers within a wave and measure. It leaves multiple waves and measures unadjusted. Reports use a 5% threshold for investigation. Deletion shifts are descriptive. Assignments may differ by language, neighborhood, mode or other unobserved factors. These patterns cannot establish misconduct.

[The related Python PR](https://github.com/finite-sample/interviewer-checks/pull/3) tests counts of wholly unanswered batteries, optionally requiring an answered reference item, under exact within-area allocation probabilities. It is a separate implementation with a different test statistic.

## Category checks

[The shared detector](categories.R) looks for an absent response code with at least 20 observations in each neighboring active wave for the same survey and item. Supply a stable item name only when wording, universe and codes permit comparison. GSS and Pew have harmonized names here. ANES candidate names vary by year, so use the [cumulative screen](results/vanished.csv) for ANES trends. A [synthetic test](test_extended.R) removes a category in each survey and checks the threshold boundary.

## Inputs

Use the base inputs in [README](README.md), R with haven, data.table and tidyselect, plus bsdtar. Run `make fetch-studies` for pinned [anesr](https://github.com/jamesmartherus/anesr/tree/21a6c66b1467c73d994700ae14ba72fb7d9c11cb) and [2024 CSV](https://github.com/mattreyes13/ANES2024/tree/ad4ee3d2a6dda9058b45e902093e3908df4d16ee) mirrors. Supply the panel at the path in [STUDY_SHA256SUMS](STUDY_SHA256SUMS). Run `make sources` for the respondent comparisons alone.

For `make extended`, supply GSS and Pew files as listed in [SURVEY_SHA256SUMS](SURVEY_SHA256SUMS). Run `shasum -a 256 -c analysis/SURVEY_SHA256SUMS` from this directory to verify default paths. GSS_DIR and PEW_DIR can override the roots in the R scripts. Source data stay local.

## What survived follow-up

Among 2,659 interviewer-wave profiles, 1,126 qualified for at least one comparison. The [3,231 comparisons](results/survey_tests.csv) span 55 wave and measure combinations. There are 118 signals across 97 profiles. Treat these as a review queue.

**Pew Pakistan.** In 2014, 22.62% of women and 0.83% of men skipped all five ratings while rating Sharif. The corresponding share among women was 4.16% in 2012 and 8.37% in 2015. These are separate samples. We cannot identify interviewers in 2014.

In [2010](results/pew_followup.csv), interviewer 26 had 29 women, 15 with no schooling. Of 145 rating opportunities, 106 went unanswered. Fifteen women skipped all five, and 12 of those rated Sharif. Interviewer 14 also interviewed only women, 18 of 30 with no schooling, and recorded all 150 ratings. This pair illustrates the range. The test compares each interviewer to others with similar assignments.

[Adding interview language Q146PAK](results/pew_language.csv) to region, sex and education keeps all 29 interviews for 26. None of 1,999 reallocations produced as extreme a maximum. For 115, 19 interviews remain comparable and the adjusted probability is .0025. For 19 it rises from .048 to .2675. Interviewers 30 and 107 also cross the 5% threshold in the tighter comparison. Results near that threshold are sensitive to the grouping and simulation. These are follow-ups on the same data.

**GSS.** In 2008, interviewer 57's 34 form 1 interviews have 36 unanswered spending items out of 238 (15.1% vs 4.4% for peers). Interviews averaged 81.5 vs 120.7 minutes. On form 2 the corresponding figures are 4 of 56 (7.1% vs 4.4%) and 88.0 vs 109.3 minutes. On the unrelated questions there are 12 omissions out of 272 on form 1 and zero out of 64 on form 2. Eight interviews on the second form offer limited evidence.

**ANES.** In 2016, ANES0099 had 45 unusable responses out of 78 (57.7% vs 26.9% for peers). All 45 carry code −89 (does not recognize the candidate). All 13 people rated both major presidential nominees. Nine recognized none of the four other candidates. One raw sequence is `70 0 -89 -89 -89 -89`. Excluding these 13 interviews changes the mean rating from 45.37 to 45.39. The six ratings cover different candidates, so familiarity matters.
