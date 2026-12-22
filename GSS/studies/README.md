# Annual GSS files compared with one another and with the cumulative release

The [35 individual cross-sections](urls.txt) from [NORC](https://gss.norc.org/get-the-data/stata.html) cover 1972–2024. The annual and cumulative files come from the same distribution (release 3a, July 2026). The 1975 link on the landing page returned HTML. The working archive is in the Stata directory. [Checksums](SHA256SUMS) pin the files.

## Which codes appear?

[Coverage](results/coverage.csv) includes 76,981 annual records and 28,455 field-year combinations. The [frequency screen](results/frequencies.csv.gz) covers 25,726 numeric field-years with at most 50 observed nonmissing values. [Sets](results/sets.csv) compares successive profiled appearances by field name across 2,709 recurring fields. A shared name or variable label does not establish common question wording. A skipped year can mean the field exceeded the cutoff.

Of 19,069 comparisons, 3,685 changed their observed numeric codes (including 516 with unchanged counts of unique values) and 5,023 changed the Stata missing tags present. The numeric dictionary sets did not change, and [no given code acquired a different label](results/label_variants.csv) within a named field in this screen. Shared release dictionaries may already harmonize historical labels. [Repeated labels](results/code_variants.csv) can also have several codes within one year.

The columns values and answered count ordinary numeric codes, including numeric refusals. Tags beginning with a period are separate. The [gap screen](results/gaps.csv) looks for a defined code with zero observations between two nearby administrations with at least 20 occurrences on each side. It requires at least two labeled numeric codes and 200 numeric responses in each comparison wave, with gaps of at most four years. A disappearing category can reflect a substantive change or an instrument change.

## Did combining years alter the records?

[Respondent comparison](results/source_checks.csv) matches 75,699 unique year and ID pairs. All 68,146,975 compared cells in 28,447 shared field-years agree, including missing tags. The only annual-only fields are BASELINESTATUS, AMERSTATUS, WTSSPS_AS and WTSSNRPS_AS in both 2022 and 2024. The annual-only respondents are exactly the AmeriSpeak oversamples (605 in 2022 and 677 in 2024), verified against SAMPLE codes 12 and 14. Count matched and annual_only once per year. Agreement cannot detect errors shared by both versions.

Use R with haven and data.table plus curl, unzip and shasum. Allow roughly 700 MB of disk for downloads, extraction and temporary data. Run `make fetch-gss` and `make gss` from the repository root. The [reader](files.R), [profiles](scan.R), [set comparison](report.R), [case reconstructions](followup.R) and [respondent comparison](compare.R) use separate annual records before checking against the pooled file.
