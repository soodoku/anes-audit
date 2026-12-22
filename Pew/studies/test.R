library(data.table)
r <- fread("Pew/studies/roster.csv")
i <- fread("Pew/studies/items.csv")
f <- fread("Pew/studies/fields.csv")
stopifnot(nrow(r)==9,sum(r$records)==303643,sum(r$profiled)==nrow(f),
          !anyDuplicated(i,by=c("country","sex","year","item")),
          all(abs(i$favorable+i$unfavorable+i$missing-1)<1e-8),
          all(abs(i$missing-i$dk-i$refusal)<1e-8))
# Reconcile a published all-sex topline with the official rounded percentages.
source("Pew/studies/files.R")
a <- pew(2014,col_select=c(COUNTRY,Q15A,weight))
a <- a[as.character(as_factor(a$COUNTRY))=="Pakistan",]
v <- as.numeric(a$Q15A)
w <- as.numeric(a$weight)
p <- sapply(1:4,function(k) weighted.mean(v==k,w))
stopifnot(all(round(100*c(p,weighted.mean(v>=8,w)))==c(2,12,17,42,27)))
