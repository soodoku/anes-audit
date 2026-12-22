if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("contact")
stopifnot(nrow(x) == 8, all(x$year == 1994 & x$VCF0901a == 51 & x$VCF0900 == 10),
          all(x$VCF0948 == 0 & x$VCF0948a == 0), any(x$id == 2649 & x$VCF0928 == 1))
print(x)
