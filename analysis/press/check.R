read <- function(name) read.csv(paste0("analysis/press/", name, ".csv"))
a <- subset(read("anes"), year %in% c(2000,2020))
g <- subset(read("gss"), year %in% c(2008,2018))
p <- read("pew")
s <- subset(read.csv("GSS/005-sexfreq/counts.csv"), group=="all")
stopifnot(identical(a$weighted,c(8.73,8.37,11.77,43.18,39.99,52.84)),
          identical(g$weighted,c(9.72,13.09,9.72,13.51,3.79,0,27.73,27.05,27.73,27.44,0,0.29)),
          nrow(s)==17, s$year[which.max(s$frequency)]==2018,
          identical(head(sort(s$assumed_zero,decreasing=TRUE),2),c(23.22,23.08)),
          identical(p$weighted[p$base=="all"],c(13.92,12.58,11.36,8.20)),
          identical(p$weighted[p$base=="four"],c(19.52,12.53,21.79,12.25)),
          all(p$n[p$base=="four"]==538),all(p$n[p$base=="all"]==1203))
print(a)
print(g)
print(p)
