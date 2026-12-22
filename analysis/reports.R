library(data.table)
read_result <- function(name) fread(paste0("analysis/results/",name,".csv"))
tests <- read_result("survey_tests")
profiles <- read_result("survey_profiles")
stopifnot(!anyDuplicated(profiles[,.(wave,who)]),all(tests$p_max>=1/2000 & tests$p_max<=1),
          all(tests$compared>=10))
flags <- tests[p_max<.05,.(signals=paste(sprintf("%s %+.3f (p %.4f, n %d)",metric,difference,
                                                p_max,compared),collapse=", ")),by=.(wave,who)]
cases <- merge(flags,profiles,by=c("wave","who"))
stopifnot(nrow(cases)==nrow(flags))
text <- c("# Interviewer screening reports","",
          "Exploratory flags from 1,999 shuffles per wave and metric. [Methods and limits](../reconstruction.md).",
          "Differences in the tests use the block average including the interviewer. Peer comparisons exclude that interviewer.",
          "A dot marks an unusable response. Examples show the interview with the most unusable responses, with ties broken by file order.",
          "Pew examples stay local. The figures describe groups of interviews and cannot establish misconduct.","")
for (i in seq_len(nrow(cases))) {
  r <- cases[i]
  timing <- if (is.na(r$median_duration)) "unavailable" else sprintf("%.1f",r$median_duration)
  example <- if (startsWith(r$wave,"Pew")) "Local only" else r$example
  text <- c(text, sprintf("## %s · %s",r$wave,r$who),"",
    sprintf("%d interviews, %.1f%% women, %.1f%% in the lower education group. Median duration in minutes was %s.",
            r$n,100*r$women,100*r$low_education,timing),
    sprintf("Missing responses averaged %.1f%% overall. In %d comparable interviews the rate was %.1f%% versus %.1f%% for peers.",
            100*r$missing,r$shared_n,100*r$local_own,100*r$local_peer),
    sprintf("Mean distinct answers %.2f. Entirely missing batteries %d. Example `%s`.",r$diversity,r$all_missing,example),
    sprintf("The outcome moves from %.4f to %.4f without this interviewer.",r$full,r$without),
    sprintf("Flagged differences include %s.",r$signals),"")
}
writeLines(head(text,-1),"analysis/results/reports.md")
# Recover frequencies from the same common schema, keeping raw response counts
# separate from the eligible denominator. Reference years are specific to each item.
source("analysis/categories.R")
fwrite(vanished(read_result("survey_categories")),"analysis/results/survey_vanished.csv")
