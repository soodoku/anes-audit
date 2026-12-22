---
name: audit-surveys
description: Audit individual survey waves, panels, cumulative releases and fieldwork for errors. Use for ANES, GSS, Pew and other repeated surveys when comparing unique values, codes, dictionaries, routing, abrupt changes, interviewer behavior or historical revisions.
---

# Audit repeated surveys

Start with the inference at risk. Name a failure condition and a counterexample. Preserve original values, missing tags and labels before cleaning. Keep raw data local. Prefer maintained readers such as haven or pyreadstat that preserve the source metadata.

## Build the inventory

1. Inventory individual studies, waves, questionnaire versions, panels and cumulative releases separately. Record URLs, releases, hashes, modes, languages, weights, sample boundaries and field dates. Report unavailable files. Screen each standalone file even if its variables never enter a cumulative release.
2. Identify the row key and the universe eligible for each question. Test uniqueness and missing keys. Report matches and unmatched records in both directions. Investigate oversamples, refreshment cohorts and attrition. Never assume file order is respondent identity.
3. Crosswalk by exact question wording, reference period, instructions, response scale and universe. A repeated name or shortened label nominates a match. Verify it against questionnaires before pooling. Keep explicit mappings for renamed questions and version-specific codes.

## Compare unique values first

For every item and survey, report a frequency table with raw code, label, observed count, interview denominator, eligible denominator when known, missing reason and source. Include documented but unused categories with zero counts. Distinguish an absent question, a structural skip, an explicit nonanswer and a blank. Treat high-cardinality numbers with ranges, quantiles and heaping checks. Do not publish free text, identifiers or sensitive rare combinations.

Compare neighboring administrations, country versions, ballots, modes, releases, and individual versus cumulative data. Compare the exact sets and counts of distinct values, not just their sizes. Report codes gained and lost, same code with different meanings, same meaning with different codes, duplicate labels, reversals, unit changes, undocumented codes and changes in missing tags. Check whether substantive numbers double as missing codes in a different field. Inspect originals before interpreting normalized spellings. Preserve the raw crosswalk alongside corrections.

## Investigate changes

- Plot shares using all interviews and eligible respondents separately. Show weighted and raw results. Screen every category, missing reason, mean, dispersion, quantile, subgroup gap and historically stable relationship. Look for sudden reversals, suspiciously identical distributions and compensating shifts. A useful starting screen is 10 percentage points within four years with 200 observations per wave. Vary thresholds and retain denominators. Inspect changes in sample, questionnaire, mode and genuine events.
- Validate skip paths, split ballots, assignment balance, mutually exclusive answers, household rosters and age progression. Test impossible combinations separately from uncommon ones. Count follow-up questions avoided through gate answers.
- Rebuild scores, source citations, rounding, weights and missing-value propagation. Diff releases by respondent and variable. Use external evidence for geography, election dates, parties and candidates. Account for redistricting and write-ins.
- For international surveys, compare country-by-year changes in subgroup gaps against other countries. Look for common changes by translation, language or fieldwork provider. Check which respondents omit an entire topic yet answer a comparable reference question.
- For interviewers, compare caseload, respondent mix, repetitions, answer diversity, selective nonresponse, implausible completeness, timing, routing, digit preference and deletion effects. Use local peers and preserve assignments within comparable blocks. Shuffle whole interviews and repeat the full search including selection of extreme groups. State what multiplicity remains. Check another battery or period. Avoid accusations based on a screen.

## Publish reproducible cases

Distinguish a statistical lead, corroborated anomaly, identified mechanism, independently verified error, documented design change and historical fix. Record null results and explain exclusions. Give each finding a stable folder, README, runnable check, inputs, raw example, counts, substantive consequence and limits. Test a constructed counterexample and reconcile a key count independently. For this repository use the survey folders, run make catalog, and follow the relevant raw rebuild instructions. Elsewhere adapt the structure to the project.

For each survey, put every case in the main README table with the file and year, a plain-English title, status and direct link. In each case README cite the source question, page or field alongside the precise discrepancy. Tabulate one or two consequences with denominators and weighting stated. Distinguish a sensitivity calculation from an established correction.

## Trace a published claim

Link the article and original survey documentation. Record the exact years, population, question, numerator, denominator, weight and release. Distinguish the author's stated choices from choices inferred by reproducing rounded estimates. Check all intervening waves for changes in eligibility. Show raw counts and weighted estimates side by side.

Change one decision at a time. For two measures of the same idea, compare both among respondents answering both and tabulate disagreements. For a ranking, compare all respondents, each item's raters and the same people rating every item. For a record, compute the previous maximum and its distance from the reported record. Report results that survive the checks too. Keep these comparisons separate from confirmed errors. See [worked examples](../../../analysis/press/).
