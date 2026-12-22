if (file.exists("check.R")) setwd("../..")
x <- read.csv("ANES/025-interview-reactions/counts.csv")
stopifnot(all(table(x$year)==15),!anyDuplicated(x[c("year","code")]))
v <- subset(x,code>0)
s <- do.call(rbind,lapply(split(v,v$year),function(d) {
  data.frame(year=d$year[1],valid=sum(d$n),fixed=sum(d$n[d$code==13]),
             by_label=sum(d$n[grepl("appeared to enjoy",d$label)]))
}))
stopifnot(nrow(s)==2,all(s$fixed==c(899,212)),all(s$by_label==c(899,667)),
          all(s$valid==c(1907,1054)))
print(s)
