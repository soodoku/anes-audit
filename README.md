# Survey error catalog

[**ANES · 25 case folders**](ANES/) · [**GSS · 4 case folders**](GSS/) · [Planned checks](analysis/ROADMAP.md)

Each case has a short explanation, a runnable check and links to the underlying counts. Status labels distinguish verified discrepancies, open questions and historical reports.

| Start here | What to look for |
|---|---|
| [ANES 001 · Missing ratings](ANES/001-vp-index/) | 736 unusable pairs become apparent preferences. |
| [ANES 014 · Election timing](ANES/014-efficacy/) | The same 1,521 people score differently when both questions come from the post-election interview. |
| [ANES 022 · House incumbency](ANES/022-house-incumbency/) | Official election records contradict 2,632 classifications. |
| [ANES 023 · Candidate names](ANES/023-house-names/) | Five surnames differ from election records. |
| [ANES 024 · Trust](ANES/024-trust-codes/) | Code 3 changes meaning between two individual studies. |
| [ANES 025 · Interview reactions](ANES/025-interview-reactions/) | Following a fixed code reverses the apparent trend. |
| [GSS 001 · Interview privacy](GSS/001-who-else/) | All 1,808 recorded answers on “no one” are negative. |
| [GSS 002 · Interviewer tenure](GSS/002-interviewer-tenure/) | The same precise value turns up across three cohorts. |
| [GSS 004 · Pay arrangements](GSS/004-waypaid/) | The same dictionary spans very different sets of observed codes. |

Run `make catalog` with base R to check all 29 cases from the published tables. To rebuild the evidence from source files, see [analysis and inputs](analysis/). [Interviewer reports](analysis/results/reports.md) cover ANES, GSS and Pew Pakistan.

[Individual ANES studies](ANES/studies/) · [Annual GSS files](GSS/studies/) · [Reusable survey audit skill](.agents/skills/audit-surveys/SKILL.md)
