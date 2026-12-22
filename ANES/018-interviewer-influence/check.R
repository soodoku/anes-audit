if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("selection"), removed == 3)
stopifnot(nrow(x) == 1, x$movable == 1031, x$observed < x$median, x$p == 0.6495)
print(x)
