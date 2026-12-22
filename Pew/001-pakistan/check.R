if (file.exists("check.R")) setwd("../..")
x <- subset(read.csv("Pew/studies/items.csv"),country=="Pakistan" & item=="us" &
            sex==2 & year %in% c(2012,2014))
stopifnot(nrow(x)==2,all(round(100*x$missing,1)==c(11.9,47.8)),
          all(round(100*x$unfavorable,1)==c(74.5,36.5)),
          all(abs(x$missing+x$unfavorable+x$favorable-1)<1e-8))
print(x)
