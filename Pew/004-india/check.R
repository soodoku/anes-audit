if (file.exists("check.R")) setwd("../..")
x <- subset(read.csv("Pew/004-india/counts.csv"),sex==2)
stopifnot(nrow(x)==2,all(round(x$favorable*100,1)==c(51.8,38.8)),
          all(round(100*x$favorable_if_answered,1)==c(82.2,84.6)),
          all(abs(x$favorable/(1-x$us_missing)-x$favorable_if_answered)<1e-8))
print(x)
