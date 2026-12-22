# What does a reported partisan website visit measure?

In the 2012 ANES, broadband users reported more visits to sites on **both** sides. Among Republicans, 20.9% of broadband users and 9.1% of dial-up users selected a conservative site. The corresponding rates for liberal sites were 14.6% and 1.0%. That is a broadband difference of 11.9 percentage points for conservative sites and 13.6 for liberal sites. A claim about preferential exposure needs both comparisons.

This exploratory audit of the ANES analysis in [The Hostile Audience](https://doi.org/10.1111/ajps.12237) uses the authors' March 10, 2014 version of the survey. The [study page](https://electionstudies.org/data-center/2012-time-series-study/) lists a later release dated May 24, 2016. The checks below use the archived microdata and compare selected frequencies with the public codebook. They do not establish that every field is unchanged across releases.

## Who reported dial-up?

The [pre-election questionnaire, p. 119](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_qnaire_pre.pdf#page=119) groups mobile, satellite, wireless and wired connections together. It asks for connection type. No speed test was involved. Of 4,599 retained respondents, 340 reported dial-up. Only 22 of those 340 were interviewed face-to-face.

| Interview and panel profile | Broadband | Dial-up | Dial-up reporting internet campaign news |
|---|---:|---:|---:|
| Face-to-face | 1,258 | 22 | 8 |
| Web, profile says no household access | 208 | 243 | 40 |
| Web, profile says household access | 2,793 | 75 | 21 |

The no-access profile group accounts for 71.5% of dial-up and 4.9% of broadband respondents. For 240 of those 243 dial-up respondents, the core profile completion date precedes the first web interview. The [user guide, pp. 21–24](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_userguidecodebook.pdf#page=21) describes providing equipment and service to panelists who lacked access. Provision, changed service and differences between questions could all matter. The profile does not establish who got service, when the individual access item was updated, or who misreported.

A separate profile checkbox for dial-up is available for 75 of 318 web dial-up respondents. Of these, 48 checked dial-up and 27 did not. Among web broadband respondents, 40 of 2,742 checked dial-up. The checklist allows multiple connections. [Profile counts](results/profile.csv) distinguish missing answers from negative answers. The agreement subset in [comparisons](results/comparisons.csv) compares the dial-up indicator alone.

## One response code warrants a fieldwork check

The [questionnaire, pp. 133–134](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_qnaire_pre.pdf#page=133) routes people reporting online campaign information to a randomized list of sites they visit at least monthly. It specifies a web option for none. In the [codebook, PDF pages 885–886](https://electionstudies.org/wp-content/uploads/2012/02/anes_timeseries_2012_userguidecodebook.pdf#page=885), the none field is inapplicable for every web interview and the refusal field is labeled face-to-face only. These published counts agree with the archived file.

| Checklist and mode | Eligible | None | Coded refusal | Don't know | Any site or program, including other |
|---|---:|---:|---:|---:|---:|
| Websites, face-to-face | 827 | 96 | 9 | 5 | 717 |
| Websites, web | 1,947 | 0 | 453 | 0 | 1,493 |
| Radio, face-to-face | 853 | 435 | 15 | 47 | 356 |
| Radio, web | 2,067 | 1,184 | 3 | 0 | 880 |

Among eligible web interviews, one record has neither a selection nor an explanatory flag. No coded website refusal also selects a listed site or other website. The distinction between no visits and refusal cannot be recovered from those indicators. The programming specification or original response export would resolve whether some none responses became refusals. Radio provides a useful comparison because its web none option is populated. The online newspaper checklist also has a high web refusal count, 648 of 2,126, alongside 694 explicit none responses. [Four checklist checks](results/batteries.csv)

The 15 named items follow their screens in both modes. The seven-point party summary agrees with the component branches across all 5,914 cases under the coding in [audit.R](audit.R), including 74 unsure or refusing leaners coded at the midpoint. The home connection item follows the home access screen. These internal agreements leave the meaning of a blank checklist open.

## Does the gap favor one's own side?

For each respondent, subtract an indicator for any opposing site from an indicator for any aligned site. Selecting both or neither gives zero. The paper's liberal pair is Huffington Post and MSNBC. The conservative pair is Drudge Report and Fox News. Subtract the average score among dial-up users from the average among broadband users. Positive numbers mean that the broadband difference is larger for aligned sites.

| Comparison | Democrats, points (SE) | Republicans, points (SE) |
|---|---:|---:|
| Unmatched | 13.4 (1.6) | −1.8 (3.3) |
| Original matching bins, pooled | 9.5 (2.4) | 4.1 (4.7) |
| Match within party | 7.6 (2.6) | 7.5 (5.2) |
| Also match interview mode and household access profile | 5.0 (3.9) | 2.2 (7.0) |
| Same, excluding flagged checklist responses before matching | 5.1 (3.8) | −0.9 (7.7) |

These are differences in matched rates, distinct from the model predictions in Figure 4. The original bins group respondents by interest, income, race, education, age and gender. The pooled comparison retains 179 Democratic and 93 Republican dial-up respondents. Requiring party and profile agreement leaves 85 and 52. The changing estimates combine changes in who can be matched with changes in weighting. Neither the change in the point estimates nor the larger uncertainty identifies the causal role of panel provision.

The unmatched standard errors treat respondents as independent. Matched standard errors allow dependence within matched sets conditional on the constructed match. They omit survey design and match construction uncertainty. The comparisons are exploratory. [Matched results](results/matching.csv) · [Unmatched counts, interview modes, alternative denominators and weighted contrasts](results/comparisons.csv)

The original outcome treats people who never reached the list as zero. Restricting to those reaching it conditions on a behavior that broadband may affect. The other eleven sites are a comparison for general news use, not a verified set of politically neutral outlets. The broadband differences for any of those eleven sites are 28.4 points among Democrats and 26.0 among Republicans. Thus greater reported exposure and greater concentration on one's own side are separate empirical questions.

## Run locally

Run `make -C media2012 check` from the parent audit directory with R, haven, gtools, MatchIt and sandwich. The module reads the adjacent partisan_broadband project's local 2012 SPSS file and deposited extract. It checks the input checksum and compares both pooled and within-party weighted rates with that project's Figure 4 data. It writes aggregate CSVs only. The parent audit runs separately with `make check`.
