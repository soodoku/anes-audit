if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("indexes"), year == 2024)
stopifnot(nrow(x) == 9, all(x$scored == 0 & x$computable > 0),
          x$computable[x$index == 648] == 4936)
print(x)
