if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("adoption_source"), source %in% 1:2 & N > 0)
stopifnot(nrow(x) == 2, all(x$source == x$cdf), x$N[x$cdf == 2] == 1130,
          x$N[x$cdf == 1] == 4041)
print(x)
print(100 * x$N[x$cdf == 1] / sum(x$N))
