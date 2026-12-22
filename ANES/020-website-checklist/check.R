if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("media2012/results/batteries"), battery == "websites")
w <- subset(x, mode == "Web")
stopifnot(nrow(w) == 1, w$eligible == 1947, w$refusal == 453,
          w$none_unavailable == w$eligible, any(x$mode == "FTF" & x$none_unavailable == 0))
print(x)
