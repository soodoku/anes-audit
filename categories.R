vanished <- function(f) {
  f <- copy(f)
  f[,survey:=sub("-.*","",wave)]
  f[,year:=as.integer(sub(".*-","",wave))]
  support <- f[,.(years=list(sort(unique(year)))),by=.(survey,item)]
  grid <- merge(unique(f[!is.na(code),.(survey,item,code)]),support,by=c("survey","item"))
  grid <- grid[,.(year=unlist(years)),by=.(survey,item,code)]
  grid[f[!is.na(code)],on=.(survey,item,code,year),n:=i.n]
  grid[is.na(n),n:=0L]
  setorder(grid,survey,item,code,year)
  grid[,previous:=shift(n),by=.(survey,item,code)]
  grid[,next_count:=shift(n,type="lead"),by=.(survey,item,code)]
  grid[n==0 & previous>=20 & next_count>=20]
}
