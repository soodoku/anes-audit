# ANES case files

[Standalone study comparisons](studies/) · [Cumulative file audit](../analysis/)

Run `make catalog` from the repository root with base R. Each check reads the committed evidence and stops if the documented finding changes. A passing check means the evidence still reproduces this finding. The raw-data rebuild commands in each folder require the [source inputs](../analysis/README.md#running-and-extending-the-audit).

| ID | Finding | Status |
|---|---|---|
| [001](001-vp-index/) | Missing VP ratings become strong Democratic scores | Coding error |
| [002](002-presidential-index/) | Missing presidential ratings become valid scores | Coding error |
| [003](003-trust/) | Trust scores for people without usable answers | Coding discrepancy |
| [004](004-rounding/) | Six indexes round half points to even | Coding discrepancy |
| [005](005-party-index/) | Four identical rating pairs produce 99 instead of 98 | Coding discrepancy |
| [006](006-education-conflict/) | Two education summaries disagree for case 432 | Internal conflict |
| [007](007-vp-sources/) | The VP index cites presidential ratings | Documentation error |
| [008](008-adoption/) | The code for no changes from 5 to 2 | Documentation error |
| [009](009-ratings/) | Values of 96–98 on four 0–10 scales | Out of range |
| [010](010-party-strength/) | Party identification and strength disagree | Internal conflict |
| [011](011-third-party/) | Which third-party votes count? | Open question |
| [012](012-mixed-mode/) | Mixed-mode codes lack Stata labels | Metadata gap |
| [013](013-shared-missing/) | The same 245 cases disappear together | Eligibility lead |
| [014](014-efficacy/) | External efficacy mixes pre-election and post-election answers | Measurement issue |
| [015](015-index-coverage/) | Nine 2024 indexes are empty | Coverage gap |
| [016](016-education-2004/) | Advanced degrees remain distinct in 2004 | Historical report cleared |
| [017](017-political-discussion/) | Political discussion codes 6 and 7 are absent | Historical report cleared |
| [018](018-interviewer-influence/) | Selecting the three most influential interviewers | Diagnostic |
| [019](019-virginia-contact/) | Eight contact summaries conflict in Virginia’s 10th | Routing lead |
| [020](020-website-checklist/) | Web respondents lacked a none option | Routing lead |
| [021](021-presidential-sources/) | The Democratic thermometer cites the Republican field | Documentation error |
| [022](022-house-incumbency/) | House incumbents classified as absent | External conflict |
| [023](023-house-names/) | Five incumbent surnames differ from FEC records | Spelling discrepancy |
| [024](024-trust-codes/) | A trust code changes from some to most of the time | Harmonization warning |
| [025](025-interview-reactions/) | Code 13 changes from enjoyment to neutral feedback | Harmonization warning |

## Adding a case

Keep the existing IDs stable. Create the next numbered folder with a README and check.R. Name the file and year. Explain the discrepancy in plain English, cite the exact source field or codebook page, and tabulate one or two consequences. Explain the limits and include the rebuild command. Include a check that fails if the discrepancy disappears. Record later fixes alongside the original evidence. Add a row here and link it from the [main catalog](../README.md). See [planned checks](../analysis/ROADMAP.md).
