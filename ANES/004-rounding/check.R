if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

counts <- sapply(c("0290","0291","0412","0413","0414","0415"), function(key) {
  x <- subset(read_result(key), year == 2020)
  raw <- if (as.integer(key) %% 2 == 0) (x[[3]] + x[[4]]) / 2 else
    (100 + x[[3]] - x[[4]]) / 2
  stopifnot(nrow(x) > 0, all(x$obs == round(raw)), all(x$pred == ceiling(raw)),
            all(x$obs == x$pred - 1))
  nrow(x)
})
stopifnot(sum(counts) == 14590)
print(counts)
