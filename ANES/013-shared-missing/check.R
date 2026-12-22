if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("minus_one")
a <- subset(read_result("adoption_source"), source == -1 & is.na(cdf))
stopifnot(nrow(x) == 26, all(x$count == 245 & x$same_as_adoption_blank),
          nrow(a) == 1, a$N == 245)
print(x)
