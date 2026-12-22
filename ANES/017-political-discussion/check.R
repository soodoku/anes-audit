if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("VCF0731")
a <- read_result("source2004")
stopifnot(setequal(names(x), c("1","5","8","9","NA","year")),
          nrow(a) == 1212, sum(is.na(a$V045153)) == 146, sum(a$talk == 9) == 147,
          all(a$talk == ifelse(is.na(a$V045153), 9, a$V045153)))
print(table(a$V045153, a$talk, useNA = "ifany"))
