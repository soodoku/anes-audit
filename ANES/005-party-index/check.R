if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("0291"), year < 2020)
stopifnot(nrow(x) == 4, setequal(x$year, c(1982,1986,1988,1992)),
          all(x$VCF0218 == 95 & x$VCF0224 == 0), all(x$pred == 98 & x$obs == 99))
print(x)
