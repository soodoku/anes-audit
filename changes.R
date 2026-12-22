library(data.table)

# Use the whole wave as the denominator so a missing code cannot quietly
# remove people from the very comparison meant to catch nonresponse.
changes <- function(counts, threshold=10, minimum=200, gap=4) {
  stopifnot(!anyDuplicated(counts,by=c("survey","item","year","code")),
            all(counts$n>=0),!anyNA(counts))
  grid <- counts[,CJ(year=unique(year),code=unique(code)),by=.(survey,item)]
  grid[counts,on=.(survey,item,year,code),n:=i.n]
  grid[is.na(n),n:=0L]
  grid[,total:=sum(n),by=.(survey,item,year)]
  stopifnot(all(grid$total>0))
  grid[,share:=100*n/total]
  setorder(grid,survey,item,code,year)
  grid[,c("from","base","before","later","after","end_n"):=
         c(shift(list(year,total,share)),shift(list(year,share,total),type="lead")),
       by=.(survey,item,code)]
  out <- grid[total>=minimum & base>=minimum & year-from<=gap &
              abs(share-before)>=threshold-1e-9]
  out[,delta:=share-before]
  out[,reversal:=fifelse(later-year<=gap & end_n>=minimum,
                         abs(after-before)<=abs(delta)/4,NA)]
  out[order(-abs(delta))]
}
