# Which checks ran where?

Run `make coverage` from the root with R, data.table and gzip. [The script](coverage.R) reads the committed study tables and writes [counts](results/test_counts.csv) and the two change lists. The first row counts profiled fields. Other fractions count flags over eligible comparisons. A flag warrants inspection. One change in question routing can move several codes.

| Check | [ANES standalone](../ANES/studies/) | [GSS annual](../GSS/studies/) | [Pew Spring](../Pew/studies/) |
|---|---:|---:|---:|
| Files | 24 (1968–2024) | 35 (1972–2024) | 9 (2009–17) |
| Numeric fields profiled across files | 27,901/31,094 | 25,726/28,455 | 6,151/6,445 |
| Observed code set changed | 1,292/2,455 | 3,685/19,069 | 246/856 |
| Count stayed the same but codes changed | 181/2,455 | 516/19,069 | 0/856 |
| Dictionary code set changed | 978/2,455 | 0/19,069 | Not compared across files |
| Share moved ≥10 percentage points | 2,617/24,743 | 6,024/143,850 | 402/2,568 |

Profiles cover numeric fields with at most 50 observed values. Pew also limits the number of labels. Counts of observed codes can change just because a rare response never appears. ANES links successive appearances of a unique short description with labels, excluding the unlabeled 2024 CSV. GSS uses field names within one release, which can harmonize older dictionaries. Neither rule guarantees identical wording. Pew compares only US and China favorability separately within country and sex. A zero in the Pew column applies only to those two questions.

[ANES and GSS jumps](results/annual_jumps.csv) compare the unweighted fraction of the full file with a given code, including missing tags, observed on at least one side. [Pew jumps](results/pew_jumps.csv) compare three weighted shares among recorded responses including don't know and refusal. These are favorable, unfavorable and no opinion combined with refusal. Both scans require at least 200 observations per side and at most four years between successive appearances. Pew stores fractions in before and value. Both lists report delta in percentage points. The [older scan](results/changes.csv) covers ANES cumulative fields, GSS panel spending and Pew Pakistan. Counts overlap and should not be added.

## What can we check against another file?

* [ANES](results/source_roster.csv) matched 64,853 of 73,745 cumulative records. Six early years lack a source and three have partial panel matches. Of [16,409,729 paired numeric entries](results/source_checks.csv), 5,749,493 differ before accounting for recoding. [Nine index checks](results/indexes.csv) found 14,643 disagreements in 390,533 comparisons. [Ten consistency checks](results/consistency.csv) found 765 in 411,023. These checks have different definitions and can overlap.
* [GSS](../GSS/studies/results/source_checks.csv) had zero disagreements in 68,146,975 matched cells including missing tags. Eight field-years lacked cumulative counterparts. Shared mistakes in both versions pass this test, as the [2012 routing example](../GSS/005-sexfreq/) illustrates for a documented design change.
* Pew has no corresponding cumulative comparison here.

## Interviewer checks

Each cell counts interviewer IDs flagged within a wave over eligible interviewer-wave tests. [Results](results/survey_tests.csv) use the maximum across eligible interviewers in each of 1,999 shuffles within comparison groups. The cutoff is p below .05 within a wave and measure. It does not adjust across all waves and measures. Differences in assignments remain possible. [Methods](reconstruction.md) · [Reports and deletion estimates](results/reports.md)

| Measure | ANES, 14 waves | GSS, 2006/08/10 panel baselines, form 1 | Pew Pakistan, 2009/10 |
|---|---:|---:|---:|
| Missing answers | 14/895 | 1/106 | 25/125 |
| Answer diversity | 4/895 | 0/106 | 18/125 |
| Interview duration | 42/748 (12 waves) | 10/106 | Not tested |
| Selective nonresponse | Not tested | Not tested | 4/125 |

[Press checks](press/) currently cover one story per survey. These are selected examples. They cannot estimate the frequency of misleading news coverage.
