if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("timing")
m <- read_result("timing_means")
shift <- weighted.mean((x$post - x$pre) / 2, x$N)
stopifnot(sum(x$N) == 1521, sum(x$N[x$pre != x$post]) == 568,
          abs(shift - diff(tail(m$mean, 2))) < 1e-8, round(shift, 2) == 3.52)
print(m)
