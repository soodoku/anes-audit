if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("0415"), year == 2008)
stopifnot(nrow(x) == 736, all(x$VCF0425 >= 98 | x$VCF0427 >= 98),
          all(x$obs %in% 98:99), all(is.na(x$pred)))
m <- subset(read_result("impact"), year == 2008 & index == 415 & gender == 0 & weighted)
stopifnot(nrow(m) == 1, round(m$published, 2) == 64.12, round(m$paired, 2) == 50.72)
print(m)
