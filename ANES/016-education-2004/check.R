if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("source2004")
expected <- c(1,1,2,3,5,5,6,7)[x$V043254 + 1]
stopifnot(nrow(x) == 1212, all(x$edu == expected),
          sum(x$edu == 6) == 223, sum(x$edu == 7) == 139)
print(table(x$V043254, x$edu))
