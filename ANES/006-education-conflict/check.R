if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("education_conflicts"), year == 1968 & id == 432)
stopifnot(nrow(x) == 1, x$six == 9, x$seven == 7)
print(x)
