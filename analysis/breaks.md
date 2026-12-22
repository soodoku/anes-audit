# 022. Who was running for reelection in 2016?

The share of all ANES respondents coded as having no incumbent running in their House district (VCF0903 = 2) went from 14.24% in 2012 to **72.18% in 2016** and back to 9.31% in 2020. These percentages describe unweighted respondents. Each district can contribute many respondents.

In 2016, 3,082 of 4,270 records say no incumbent ran. In **2,632 of those records, across 259 districts in 44 states**, the [FEC election results](https://www.fec.gov/resources/cms-content/documents/federalelections2016.xlsx) identify an incumbent in the general election. The discrepancy is already present in the [individual study, V168516](https://electionstudies.org/wp-content/uploads/2018/12/anes_timeseries_2016_userguidecodebook.pdf#page=2211).

| District | ANES records coded open | FEC incumbent | ANES records listing that surname under the same party |
|---|---:|---|---:|
| KS-04 | 48 | Michael Pompeo | 48 |
| NC-01 | 42 | G. K. Butterfield | 42 |
| TN-02 | 38 | John Duncan Jr. | 38 |
| TN-05 | 38 | Jim Cooper | 38 |

Kansas illustrates why this matters. The FEC records 166,998 general-election votes for incumbent Mike Pompeo. The ANES Republican candidate field V168519 names Michael Richard 'Mike' Pompeo. Yet the study assigns race type 55, which means both major parties fielded candidates and no incumbent ran. The cumulative file carries that classification through to VCF0902, VCF0903 and VCF0904. Those three fields agree with one another in all 4,270 records under the open-seat check.

Within the 2,632 conflicts, 2,596 have a matching surname in the corresponding party's candidate field. [The remaining 36](results/house_names.csv) have five spelling differences, including Esty/Etsy and Shuster/Schuster. The names corroborate the district match. They do not determine which cases get counted.

**Implication.** Avoid using the released 2016 indicator to separate open seats from incumbent races without reconstructing it. Removing just the identified conflicts leaves 450 records coded open (10.54% of all respondents). This is a sensitivity calculation. We have not validated the remaining 450 as open seats. The [cumulative codebook](https://electionstudies.org/wp-content/uploads/2026/02/anes_timeseries_cdf_codebook_var_20260205.pdf#page=397) notes candidate preload problems. The comparison does not establish what caused the miscoding.

## How to check it

[house.R](house.R) joins VCF0006 to V160001 and uses sample address state and district V161010e/f. District numbers match VCF0900 for all 4,270 records. V168516 reproduces VCF0902 after converting −4 to 99. For the FEC House results sheet we require the incumbent marker and either positive general votes or an explicit unopposed entry. We exclude the KS-01 R/W write-in and map at-large district 00 to ANES district 1. Multiple party lines count once. For name corroboration we take the leading party letter, check V168517 or V168519, and ignore case, punctuation and the accent in Sánchez.

[District results](results/house2016.csv) include all sampled districts. A blank FEC candidate means we found no qualifying incumbent entry. The FEC indicator and the ANES question can differ for special elections or redistricting. Check individual districts before making corrections.

## The standing test

[changes.R](changes.R) compares each response code with its share in the previous active wave. We keep changes of at least 10 percentage points in at most four years with at least 200 records per wave. A reversal means the next active wave within four years closes at least three quarters of the gap, with the same sample minimum. A blank reversal means insufficient follow-up. An absent category contributes zero within an observed wave. Entirely absent waves are skipped.

[All flagged changes](results/changes.csv) use unweighted shares of the entire wave for ANES numeric items with at most 150 distinct stored values, including blanks and coded missing values. GSS and Pew use the [selected survey batteries](reconstruction.md) and their eligible samples. These simple thresholds favor large shifts and can miss changes in small subgroups. The 7,160 ANES, three GSS and seven Pew rows count codes, so a shift between two categories can appear twice. Election cycles, routing, changes in eligibility and actual opinion shifts can all produce flags. For example, the 2008 spike in assessments that the economy got much worse (VCF0871) merits a different interpretation from a district fact we can check directly.

Install R packages data.table, haven and readxl. With the [study inputs](reconstruction.md#inputs) in place, run `make fetch-fec` once, then `make changes` using the committed frequency tables. Run `make extended` to regenerate those tables too.
