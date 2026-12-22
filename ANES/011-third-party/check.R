if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("third_party")
stopifnot(nrow(subset(x, year == 2004 & VCF0706 == 3 & V045026 == 5)) == 4,
          nrow(subset(x, year == 2020 & VCF0704 == 3)) == 98,
          nrow(subset(x, year == 2024 & VCF0704 == 3)) == 17)
print(table(x$year))
