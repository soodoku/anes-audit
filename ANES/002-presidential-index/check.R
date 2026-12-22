if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("0413"), year == 2008)
stopifnot(nrow(x) == 51, all(x$VCF0424 >= 98 | x$VCF0426 >= 98),
          all(is.na(x$pred)), all(x$obs %in% 98:99))
print(head(x))
