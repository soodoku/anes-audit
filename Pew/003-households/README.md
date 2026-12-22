# 003 · 47 interviews report more children than people in the household

**Internal conflict** · 2009–11, 2014, 2016 · Global Attitudes, household counts

One question counts everyone living in the household, including the respondent. Another counts children under 18 living there. A child count larger than the household size is impossible under those definitions. Excluding codes 98 and 99 leaves 145,875 paired responses.

| Year and fields (people / children) | Usable pairs | More children than people | Equal counts |
| --- | ---: | ---: | ---: |
| 2009 Q102 / Q101 | 25,066 | 30 | 48 |
| 2010 Q137 / Q136 | 23,554 | 1 | 0 |
| 2011 Q128 / Q127 | 27,752 | 0 | 0 |
| 2014 Q155 / Q156 | 47,225 | 0 | 0 |
| 2016 Q123 / Q124 | 22,278 | 16 | 81 |

Subtracting children from household size produces 47 negative adult counts and 129 zeros. Keep the zeros separate until age eligibility is checked. We cannot determine which field is wrong. The [Pew questionnaires and SPSS files](https://www.pewresearch.org/global/datasets/) include the [2009 survey](https://www.pewresearch.org/global/dataset/spring-2009-survey-data/) and [2016 survey](https://www.pewresearch.org/global/dataset/spring-2016-survey-data/). The [rebuild](rebuild.R) verifies both question labels. [Country counts](counts.csv).

Run `Rscript Pew/003-households/check.R` from the repository root. [Study files and methods](../studies/).
