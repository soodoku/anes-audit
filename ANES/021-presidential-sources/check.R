if (file.exists("check.R")) setwd("../..")
source("analysis/read.R")

x <- subset(read_result("source_therm"), year <= 2012)
stopifnot(nrow(x) == 12, all(x$cited_dem == x$rep), sum(x$compared) == 26800,
          all(x$dem_matches == x$compared), sum(x$dem_matches_rep) == 2825)
print(x)
