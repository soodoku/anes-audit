if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- read_result("house_names")
d <- subset(read_result("house2016"), nzchar(candidate) & open > 0)
stopifnot(nrow(x) == 5, sum(x$n) == 36, sum(d$open - d$same_name) == sum(x$n),
          any(x$candidate == "Esty, Elizabeth" & x$anes_name == "Elizabeth H. Etsy"))
print(x)
