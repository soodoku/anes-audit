# Interviewer influence and repeated ratings

[All exclusions](results/influence.csv) · [Selection test](results/selection.csv) · [Code](influence.R)

The most conspicuous shift was easy to reproduce by chance within sampling areas. The larger differences in unanswered questions deserve more attention.

| Study | Interviewer IDs | Interviews | Rating variables | Average Democratic minus Republican rating | After removing three in each direction |
|---|---:|---:|---|---:|---:|
| 1972 pre | 231 | 2,704 | V720253–266 | −16.47 | −17.54 to −15.57 |
| 1974 post | 176 | 1,575 | V742338–355 | No presidential contest | |
| 1976 pre | 197 | 2,260 | V763297–312 | +1.74 | +0.88 to +2.72 |
| 2004 pre | 94 | 1,212 | V043038–051 | −1.83 | −3.29 to +0.31 |

The gap uses only two valid presidential ratings. For each measure, remove every interviewer individually. Then take up to three whose individual omissions move the mean furthest in the same direction and remove them together. These are selected examples, not confidence intervals or an exhaustive search of triples.

## A sign reversal in 2004

Among 1,191 pairs, removing interviewer 30053606 moves Kerry minus Bush up 0.92 points. Removing 30053606, 11072603 and 27959000 together moves it up 2.15 points. None of the three has duplicate or uniform batteries among respondents with eight or more ratings. The first has no usable local peer comparison.

To account for looking across 94 interviewers, shuffle the paired differences within sampling areas, preserving each interviewer's caseload. Re-select the three largest positive shifts on every draw. Of 1,191 differences, 1,031 can move between interviewers. The median selected shift across 1,999 shuffles was 2.22 points. With a one-draw correction, the upper-tail probability was 0.6495. This check assumes assignments are interchangeable within areas. It does not account for choosing the year or outcome after inspection.

## Nonresponse and duplication

* In 1976, interviewer 152064 had 130 missing ratings out of 240 (54.2%). Other interviewers in the same areas averaged 20.5% using this interviewer's mix of areas. Three of 15 interviews lacked all 16 ratings. Excluding this interviewer moves the overall missing share from 18.09% to 17.85%. Check form, language, dates and assignments before interpreting the gap.
* The [1972 check](findings.md#interviewer-check) also shows concentration after conditioning on form, schooling and sampling area.
* All repeated sequences with at least eight valid ratings are strings of 50s. One pair in 1974 and two pairs in 1976. There were none in 1972 or 2004. Repeated mixed sequences in the unfiltered 1976 file included zero-weight records. For example, interview numbers 3777 and 1555 have identical ratings but weights 1.5 and 0 respectively. Treating both as independent evidence of interviewer behavior would be premature.

## Reading the table

Statistics describe unweighted interviews. The merged study includes extra panel records. Restrict 1974 and 1976 to positive V742003 and V763003 respectively. In 1972 omit the one outlying missing interviewer identifier (999999999 in the documentation, stored as 1000000000). Apply the older rating cutoff of 97 through 1976 and allow 100 in 2004. The separate 2012 media analysis has no verified main interviewer ID in its extract.

Each row gives the mean with and without the indicated IDs. Shift equals the latter minus the former. Missing is the fraction of unusable ratings. All missing is an indicator for an empty battery. Midpoint is the share of valid ratings equal to 50. Uniform means all available ratings are equal. Duplicate requires an identical raw sequence under the same interviewer, including missing codes. Both require at least eight valid answers. Mean rating averages within person first. Overlap counts usable interviews with at least five usable interviews by other interviewers in the same nonzero sampling area. Peer gap averages the differences from those local means. The interviewer numbers identify groups in the archived files. These diagnostics cannot establish misconduct.
