source("GSS/studies/files.R")
path <- Sys.glob("data/gss/*.dta")
stopifnot(length(path)==1)
keys <- read_dta(path,col_select=c(year,id))
stopifnot(!is.unsorted(keys$year),!anyNA(keys),!anyDuplicated(keys))
compare <- function(y) {
  annual_file <- annual(y)
  idx <- which(keys$year==y)
  cum <- read_dta(path,skip=min(idx)-1,n_max=length(idx))
  names(cum) <- tolower(names(cum))
  j <- match(annual_file$id,cum$id)
  annual_only <- sum(is.na(j))
  annual_file <- annual_file[!is.na(j),]
  j <- j[!is.na(j)]
  stopifnot(all(cum$year==y),!anyDuplicated(j),length(j)==nrow(cum))
  cat(y,length(j),"\n")
  items <- names(annual_file)
  diffs <- vapply(items,function(key) {
    a <- annual_file[[key]]
    b <- cum[[key]][j]
    if (is.null(b)) return(NA_integer_)
    if (is.numeric(a) && is.numeric(b)) {
      a <- as.numeric(a)
      b <- as.numeric(b)
      missing <- is.na(a)|is.na(b)
      return(sum(a[!missing]!=b[!missing])+sum(encode(a[missing])!=encode(b[missing])))
    }
    sum(is.na(a)!=is.na(b) | (!is.na(a)&!is.na(b)&a!=b))
  },integer(1))
  data.table(year=y,item=items,matched=length(j),annual_only,different=diffs)
}
d <- rbindlist(lapply(unique(as.numeric(keys$year)),function(y) {
  result <- compare(y)
  saveRDS(result,sprintf("data/gss/compare_%s.rds",y))
  result
}))
fwrite(d,"GSS/studies/results/source_checks.csv")
print(d[,.(pairs=.N,cells=sum(matched[!is.na(different)]),absent=sum(is.na(different)),differences=sum(different,na.rm=TRUE))])
