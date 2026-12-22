source("GSS/studies/files.R")
profile <- function(year) {
  a <- annual(year)
  keep <- vapply(a,function(x) is.numeric(x) && length(unique(x[!is.na(x)]))<=50,TRUE)
  cat(year,nrow(a),ncol(a),sum(keep),"\n")
  rows <- lapply(names(a)[keep],function(key) {
    x <- a[[key]]
    labs <- attr(x,"labels")
    label <- attr(x,"label")
    obs <- encode(x)
    codes <- unique(c(obs,encode(labs)))
    stopifnot(!anyDuplicated(encode(labs)))
    data.frame(year,item=key,question=if(is.null(label)) "" else label,
               code=codes,n=tabulate(match(obs,codes),length(codes)),
               label=if(length(labs)) names(labs)[match(codes,encode(labs))] else NA_character_)
  })
  list(roster=data.table(year,respondents=nrow(a),fields=ncol(a),profiled=sum(keep)),
       counts=rbindlist(rows))
}
years <- as.integer(substr(basename(head(readLines("GSS/studies/urls.txt"),-1)),1,4))
out <- lapply(years,profile)
fwrite(rbindlist(lapply(out,"[[","roster")),"GSS/studies/results/coverage.csv")
x <- rbindlist(lapply(out,"[[","counts"))
saveRDS(x,"data/gss/counts.rds")
