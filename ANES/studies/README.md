# Standalone ANES study audit

[Coverage](coverage.csv) spans 24 files from 1968 through 2024. Each study contributes its entire file, including records and fields outside the cumulative release. [Inputs](../../analysis/reconstruction.md#inputs) are mirrors. Run `make fetch-studies` and `make anes-studies` from the root with R, haven, data.table and bsdtar.

[Profiles](fields.csv) and [code counts](frequencies.csv.gz) cover 27,901 of 31,094 field-years. The screen selects numeric fields with up to 50 observed nonmissing values. The 2024 CSV has no embedded value labels, so it contributes observed counts only. Earlier elections and higher-cardinality fields remain outside this scan.

[Potential matches](sets.csv) require a repeated variable description at least 12 characters long, unique within each participating year, with embedded labels. We normalize spacing and case. This yields 2,455 comparisons across 1,983 descriptions. The set of observed numeric codes changes in 1,292 comparisons. In 181 of them, the count of unique values stayed the same. Numeric missing codes count toward these sets.

[Same code, different label](label_changes.csv) and [same label, different code](code_changes.csv) compare successive observed appearances of each code or unambiguous answer label. We remove a leading numeric prefix and ignore case. Abbreviations, changed wording, reused headings and administrative fields create false positives. Verify the original questions before pooling. See [trust in government](../024-trust-codes/) for a concrete example.
