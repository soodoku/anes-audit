if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("vp_sources")
stopifnot(identical(x$variable, c("VCF0414","VCF0415")), all(x$cases == 7685),
          all(x$notes == x$cases), all(x$sources == c(2052,2045)))
print(x)
