# 002 · 123 interviewer IDs share a tenure of 191 days

**Construction lead.** INTYRS category 5 indicates at least ten years at NORC. The interview counts in this category are 234 in 2008, zero in 2010 and 225 in 2012.

The more precise INTYRS_0418 field reaches only nine years in 2010. Of 2,017 interviews with reported tenure, 1,279 have exactly 191/365 of a year within rounding tolerance. They span 123 distinct interviewer IDs. Interview counts weight interviewers by caseload. A common training date, administrative reference date or imputation could produce this concentration. Check the source dates before inferring a staffing change. These data do not establish interviewer misconduct.

[Counts](counts.csv) · [Check](check.R) · [Raw reconstruction](../studies/followup.R). Run `Rscript GSS/002-interviewer-tenure/check.R`.

## Does it follow a cohort or a calendar year?

[The three panel files](panels.csv) have a combined nine cohort-wave observations. In 2010 the concentration appears in wave 3 of the 2006 cohort (783/1,249 valid records), wave 2 of the 2008 cohort (919/1,566), and wave 1 of the 2010 cohort (1,279/2,017). It appears in none of the other six waves. This implicates the calendar year. Interviewers can work on multiple cohorts, and the 2010 baseline repeats the cross-section. Treat these as related records.

Run `Rscript GSS/002-interviewer-tenure/panels.R` with the three local GSS panel files in [the input list](../../analysis/SURVEY_SHA256SUMS). The panel comparison tolerates rounding to within 0.0000001 year.
