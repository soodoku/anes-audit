# Survey audit

Browse the [ANES](#anes), [GSS](#gss) and [Pew](#pew) findings. Each case links the source material to a numerical comparison and a runnable check. Open questions and changes in coding are listed alongside confirmed errors.

[Which tests ran on which files?](analysis/coverage.md) · [Rechecking The Atlantic, The Washington Post and The Diplomat](analysis/press/)

## ANES

| File and year | What we found | Status | Case |
|---|---|---|---|
| 2008 · Cumulative VCF0415 | Missing ratings become strong Democratic preferences | Coding error | [001](ANES/001-vp-index/) |
| 2008 · Cumulative VCF0413 | Missing presidential ratings push the Democratic share above half | Coding error | [002](ANES/002-presidential-index/) |
| 2008 · Cumulative VCF0656 | People who answered none of the trust questions receive zero | Coding error | [003](ANES/003-trust/) |
| 2020 · Cumulative VCF0290–91 and VCF0412–15 | Six rating scores round half points differently from the instructions | Coding discrepancy | [004](ANES/004-rounding/) |
| 1982, 1986, 1988, 1992 · Cumulative VCF0291 | Four identical pairs of party ratings produce 99 instead of 98 | Coding error | [005](ANES/005-party-index/) |
| 1968 · Cumulative VCF0140 and VCF0140a | An advanced degree disappears in the shorter education measure | Internal conflict | [006](ANES/006-education-conflict/) |
| 2020 · Cumulative VCF0414–15 | The source list points to presidential candidates for two vice-presidential measures | Documentation error | [007](ANES/007-vp-sources/) |
| 2024 · Cumulative VCF0878 and study V241379 | The dictionary sends all 1,130 no answers to the wrong code | Documentation error | [008](ANES/008-adoption/) |
| 2024 · Study V242432–35 and cumulative VCF9201–02, VCF9207–08 | Eight ratings exceed the maximum of 10 | Out of range | [009](ANES/009-ratings/) |
| 1952–2004 · Cumulative VCF0301 and VCF0305 | Party strength disagrees with party identification in 655 records | Internal conflict | [010](ANES/010-party-strength/) |
| 2004, 2020, 2024 · Cumulative VCF0704 and VCF0706 | Votes outside the listed elections get the major third-party code | Open question | [011](ANES/011-third-party/) |
| 2024 · Cumulative VCF0017 | Stata leaves four interview-mode codes unlabeled | Metadata gap | [012](ANES/012-mixed-mode/) |
| 2024 · Cumulative, 26 fields and VCF0878 | The same 245 people have missing values on 26 fields | Eligibility lead | [013](ANES/013-shared-missing/) |
| 1996 · Cumulative VCF0648 and study V960568, V961244–45 | A two-question score mixes pre-election and post-election answers | Measurement issue | [014](ANES/014-efficacy/) |
| 2024 · Cumulative, nine indexes | The release contains answers but leaves nine indexes empty | Coverage gap | [015](ANES/015-index-coverage/) |
| 2004 · Study V043254 and cumulative VCF0140a | The current file preserves advanced degrees | Historical report cleared | [016](ANES/016-education-2004/) |
| 1984–2020 · Cumulative VCF0731, 2004 study V045153 | Undocumented discussion codes 6 and 7 no longer appear | Historical report cleared | [017](ANES/017-political-discussion/) |
| 2004 · Study V043038–051 | Removing three interviewers reverses a rating gap, as often happens by chance | Diagnostic | [018](ANES/018-interviewer-influence/) |
| 1994 · Cumulative VCF0948 and VCF0948a | Zero reported contacts becomes missing in one Virginia district | Routing lead | [019](ANES/019-virginia-contact/) |
| 2012 · Time Series, pre-election website checklist | The web checklist has 453 refusals and no recorded option for none | Routing lead | [020](ANES/020-website-checklist/) |
| 1968–2012 · Cumulative VCF0424 | The Democratic rating cites the Republican candidate in 12 elections | Documentation error | [021](ANES/021-presidential-sources/) |
| 2016 · Study V168516 and cumulative VCF0902–04 | House incumbents are classified as absent in 259 districts | External conflict | [022](ANES/022-house-incumbency/) |
| 2016 · Study V168517 and V168519 | Five candidate surnames differ from election records | Spelling discrepancy | [023](ANES/023-house-names/) |
| 1968, 1970 · Studies V680504 and V700151 | Code 3 changes from some to most of the time on trust in government | Harmonization warning | [024](ANES/024-trust-codes/) |
| 2012, 2016 · Studies iwrobspost_react1 and V168119 | Code 13 changes from enjoyment to neutral feedback | Harmonization warning | [025](ANES/025-interview-reactions/) |

## GSS

| File and year | What we found | Status | Case |
|---|---|---|---|
| 2022 · Cross-section WHOELSE1–6 | All 1,808 recorded answers to “no one” are negative | Routing lead | [001](GSS/001-who-else/) |
| 2008–12 · Cross-sections and panels INTYRS | 123 interviewer IDs share the same 191-day tenure in 2010 | Construction lead | [002](GSS/002-interviewer-tenure/) |
| 2002 · Cross-section ADHDKNOW | Two codes mean “no answer,” but one survives missing-value exclusion | Coding ambiguity | [003](GSS/003-two-no-answer-codes/) |
| 2002–22 · Cross-sections WAYPAID | A stable dictionary hides changing payment categories | Comparability warning | [004](GSS/004-waypaid/) |
| 2012 · Cross-section SEXFREQ | Skipping 405 people with zero partners cuts the measured share reporting no sex to 3.1% | Documented routing change | [005](GSS/005-sexfreq/) |

## Pew

| File and year | What we found | Status | Case |
|---|---|---|---|
| 2012–14 · Global Attitudes, Pakistan Q8A/Q15A | The fall in unfavorable US ratings mostly reappears as nonresponse | Measurement issue | [001](Pew/001-pakistan/) |
| 2010 · Global Attitudes, Pakistan Q7 and Q35 | Some interviews lack five ratings but include a rating of Nawaz Sharif | Fieldwork lead | [002](Pew/002-interviewers/) |
| 2009–11, 2014, 2016 · Global Attitudes, household counts | 47 interviews report more children than people in the household | Internal conflict | [003](Pew/003-households/) |
| 2016–17 · Global Attitudes, India Q10A/Q12a | The apparent trend in women’s US ratings reverses with the denominator | Measurement issue | [004](Pew/004-india/) |

## Reproduce the findings

Run `make catalog` from the repository root with base R to check the published evidence for all 34 cases. A passing check means the documented result is reproducible. It does not establish that an open question is an error.

- [ANES individual studies](ANES/studies/) and [cumulative reconstruction](analysis/)
- [GSS annual files and panel follow-up](GSS/)
- [Pew country comparisons](Pew/studies/) and [interviewer reports](analysis/results/reports.md)
- [Survey audit skill](.agents/skills/audit-surveys/SKILL.md) and [planned checks](analysis/ROADMAP.md)
