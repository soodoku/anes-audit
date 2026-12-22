if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("0656"), year == 2008)
stopifnot(sum(is.na(x$pred)) == 6, all(x$obs[is.na(x$pred)] == 0),
          sum(x$pred != x$obs, na.rm = TRUE) == 49)
print(subset(x, is.na(pred)))
stopifnot(round(mean(x$pred - x$obs, na.rm = TRUE), 2) == 20.31)
