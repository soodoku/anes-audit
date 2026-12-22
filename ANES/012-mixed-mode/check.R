if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("code_flags"), year == 2024 & variable == "VCF0017")
stopifnot(setequal(x$code, 6:9), sum(x$n) == 534, all(x$pdf & !x$stata))
print(x)
