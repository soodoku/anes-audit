if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("VCF0305_diff")
stopifnot(nrow(x) == 655, sum(x$expected == 0) == 579, sum(x$obs == 0) == 71,
          all(x$expected != x$obs))
print(subset(x, expected != 0 & obs != 0))
