source("analysis/support.R")
r <- fread("GSS/studies/results/source_checks.csv")
s <- fread("GSS/studies/results/sets.csv")
g <- fread("GSS/studies/results/gaps.csv")
stopifnot(uniqueN(r$year)==35,sum(r[!is.na(different),matched])==68146975,
          sum(is.na(r$different))==8,all(r[!is.na(different),different]==0),
          nrow(s)==25726,nrow(g[item=="whoelse6" & year==2022 & n==0])==1)
# Equal numbers of categories can hide a substituted value. An unused
# dictionary entry must be retained even when its observed count is zero.
fake <- data.table(item="question",year=rep(1:2,each=4),question="x",
                   code=rep(c("1","2","3",".d"),2),label=rep(c("a","b","c","dk"),2),
                   n=c(10,10,0,1,10,0,10,1))
z <- compare_sets(fake)
stopifnot(z$value_change[2],z$observed[2]==z$observed[1],!z$dictionary_change[2],
          !z$tag_change[2])
