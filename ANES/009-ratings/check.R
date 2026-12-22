if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("rating_sources")
v <- as.matrix(x[-1])
stopifnot(nrow(x) == 5, sum(v > 10) == 8, all(v[v > 10] %in% 96:98),
          sum(x$id == 328663) == 1, all(v[x$id == 328663, ] == 98))
print(x)
