source("analysis/values.R")
# Value labels may have a leading code and historical files mix encodings.
clean <- function(v) {
  if (!length(v)) return("")
  bad <- !validUTF8(v)
  v[bad] <- iconv(v[bad],"latin1","UTF-8")
  trimws(gsub("[[:space:]]+"," ",v))
}
profile <- function(year) {
  e <- new.env()
  a <- if (year==2024) fread("data/studies/2024.csv") else
    e[[load(sprintf("data/studies/timeseries_%d.rda",year),e)[1]]]
  keep <- vapply(a,function(x) is.numeric(x) && length(unique(x[!is.na(x)]))<=50,TRUE)
  cat(year,ncol(a),sum(keep),"\n")
  rows <- lapply(names(a)[keep],function(field) {
    x <- a[[field]]
    labs <- attr(x,"labels")
    label <- clean(attr(x,"label"))
    obs <- encode(x)
    codes <- unique(c(obs,encode(labs)))
    data.frame(year,field,question=label,code=codes,n=tabulate(match(obs,codes),length(codes)),
      label=if(length(labs)) clean(names(labs))[match(codes,encode(labs))] else NA_character_)
  })
  list(roster=data.table(year,respondents=nrow(a),fields=ncol(a),profiled=sum(keep)),
       counts=rbindlist(rows))
}
years <- fread("analysis/results/source_roster.csv")[year>=1968,year]
out <- lapply(years,profile)
fwrite(rbindlist(lapply(out,"[[","roster")),"ANES/studies/coverage.csv")
x <- rbindlist(lapply(out,"[[","counts"))
saveRDS(x,"data/annual_anes.rds")
