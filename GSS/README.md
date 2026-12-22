# General Social Survey

| Case | Evidence | Status |
|---|---|---|
| [001 · Who else was present?](001-who-else/) | In 2022, 1,221 interviews recorded no on all six options, including “no one.” | Routing or coding lead |
| [002 · Interviewer tenure](002-interviewer-tenure/) | 123 interviewer IDs have the same 191-day value in 2010. The pattern follows the year across three panels. | Construction lead |
| [003 · Two no-answer codes](003-two-no-answer-codes/) | ADHDKNOW records 47 numeric threes and 12 tagged missing values with the same label. | Coding ambiguity |
| [004 · How people are paid](004-waypaid/) | The dictionary stays at 12 options while the observed count goes from 4 to 10 to 3. | Comparability warning |
| [005 · Sex frequency](005-sexfreq/) | All 405 people reporting zero partners skipped the frequency question in 2012. | Documented routing change |

[Study inventory and methods](studies/) · [Disappearing categories](studies/results/gaps.csv) · [Observed and defined codes by year](studies/results/sets.csv)

Run `make catalog` from the root to check all published cases. Run `make fetch-gss` and `make gss` to rebuild the annual and cumulative comparisons. The panel follow-up has [separate inputs](002-interviewer-tenure/).
