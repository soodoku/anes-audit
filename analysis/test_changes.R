source("analysis/cdf.R")
source("analysis/changes.R")
fake <- data.table(survey="Test",item="x",year=c(2000,2000,2002,2004,2004),
                   code=c("a","b","b","a","b"),n=c(20,180,200,16,184))
r <- changes(fake)
stopifnot(nrow(r)==2, r[code=="a",delta]==-10, all(r$reversal),
          r[code=="a",n]==0, nrow(changes(fake,minimum=201))==0,
          nrow(changes(fake,gap=1))==0,
          nrow(changes(fake[year!=2002]))==0)
fake[year==2004,year:=2010]
stopifnot(all(is.na(changes(fake)$reversal)))
# Recount directly from the cumulative records, bypassing the frequency tables.
s <- fread("analysis/results/changes.csv")
jump <- s[item=="VCF0903" & year==2016 & code=="2"]
stopifnot(nrow(jump)==1,jump$reversal, jump$n==3082,
          all(s$year-s$from<=4),all(s$base>=200),all(s$total>=200))
x <- haven::read_dta(cdf_bytes(),col_select=c(VCF0004,VCF0903))
p <- sapply(c(2012,2016,2020),function(y) mean(x$VCF0903[x$VCF0004==y]==2)*100)
stopifnot(max(abs(p-c(jump$before,jump$share,jump$after)))<1e-8)
