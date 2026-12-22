# Survey error catalog

[**ANES · Browse the 23 case folders**](ANES/) · [GSS](GSS/) · [Planned checks](analysis/ROADMAP.md)

Each case has a short explanation, a runnable check and links to the underlying counts. Status labels distinguish verified discrepancies, open questions and historical reports.

| Start here | What to look for |
|---|---|
| [ANES 001 · Missing ratings](ANES/001-vp-index/) | 736 unusable pairs become apparent preferences. |
| [ANES 014 · Election timing](ANES/014-efficacy/) | The same 1,521 people score differently when both questions come from the post-election interview. |
| [ANES 022 · House incumbency](ANES/022-house-incumbency/) | Official election records contradict 2,632 classifications. |
| [ANES 023 · Candidate names](ANES/023-house-names/) | Five surnames differ from election records. |

Run `make catalog` with base R to check the ANES cases from the published tables. To rebuild the evidence from source files, see [analysis and inputs](analysis/). [Interviewer reports](analysis/results/reports.md) cover ANES, GSS and Pew Pakistan.
