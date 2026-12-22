source("GSS/studies/files.R")
years <- fread("GSS/studies/results/coverage.csv")$year
rows <- lapply(years[years>=1988 & years<=2018], function(y) {
  a <- annual(y)
  if (!all(c("partners","sexfreq") %in% names(a))) return(NULL)
  count <- function(b, group) {
    zero <- b$partners %in% 0
    skip <- zero & encode(b$sexfreq)==".i"
    f <- as.numeric(b$sexfreq)
    w <- as.numeric(b$wtssall)
    pct <- function(x) round(100*weighted.mean(x==0,w,na.rm=TRUE),2)
    adjusted <- f
    if (y==2012) adjusted[skip] <- 0
    data.frame(year=y, group, zero_partners=sum(zero), skipped=sum(skip),
               positive=sum(f[zero]>0,na.rm=TRUE), answers=sum(!is.na(f)),
               never=sum(f==0,na.rm=TRUE), frequency=pct(f),
               assumed_zero=pct(adjusted), partners=pct(as.numeric(b$partners)))
  }
  rbind(count(a,"all"),count(subset(a,age>=18 & age<=29 & sex==1),"men18_29"))
})
out <- rbindlist(rows)
fwrite(out,"GSS/005-sexfreq/counts.csv")
