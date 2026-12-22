if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("house2016"), nzchar(candidate) & open > 0)
stopifnot(nrow(x) == 259, sum(x$open) == 2632, sum(x$same_name) == 2596,
          all(x$running == 0), !any(x$state == "KS" & x$district == 1))
print(head(x))
