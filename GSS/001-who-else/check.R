if (file.exists("check.R")) setwd("../..")
x <- read.csv("GSS/001-who-else/counts.csv")
stopifnot(identical(x$year,c(2018L,2022L,2024L)),all(x$none_yes==c(1441,0,985)),
          all(x$all_six_no==c(125,1221,0)),x$complete[2]==1808)
print(x)
