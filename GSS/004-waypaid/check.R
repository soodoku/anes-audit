if (file.exists("check.R")) setwd("../..")
x <- subset(read.csv(gzfile("GSS/studies/results/frequencies.csv.gz"),colClasses="character"),
            item=="waypaid" & !startsWith(code,"."))
x$n <- as.integer(x$n)
out <- do.call(rbind,lapply(split(x,x$year),function(z) {
  data.frame(year=z$year[1],defined=nrow(z),observed=sum(z$n>0),
             salary_or_hourly=sum(z$n[z$code %in% c("1","2")]),
             other=z$n[z$code=="3"],detailed=sum(z$n[as.integer(z$code)>3]))
}))
stopifnot(nrow(out)==6,all(out$defined==12),all(out$observed==c(3,3,8,4,10,3)),
          all(tail(out$other,3)==c(148,0,219)),all(tail(out$detailed,3)==c(1,153,0)))
print(out)
