source("GSS/studies/files.R")
presence <- function(year) {
  a <- annual(year)
  q <- as.matrix(a[paste0("whoelse",1:6)])
  q <- q[complete.cases(q),]
  stopifnot(all(q %in% 1:2))
  named <- rowSums(q[,1:5]==1)
  data.table(year,complete=nrow(q),none_yes=sum(q[,6]==1),
             all_six_no=sum(named==0 & q[,6]==2),both=sum(named>0 & q[,6]==1))
}
tenure <- function(year) {
  a <- annual(year)
  years <- as.numeric(a$intyrs_0418)
  ids <- as.numeric(a$intid)
  same <- which(abs(years-191/365)<1e-10)
  data.table(year,interviews=nrow(a),valid=sum(!is.na(years)),
             ten_plus=sum(a$intyrs==5,na.rm=TRUE),max_years=max(years,na.rm=TRUE),
             at_191_days=length(same),ids_at_191_days=uniqueN(na.omit(ids[same])))
}
fwrite(rbindlist(lapply(c(2018,2022,2024),presence)),"GSS/001-who-else/counts.csv")
fwrite(rbindlist(lapply(c(2008,2010,2012),tenure)),"GSS/002-interviewer-tenure/counts.csv")
v <- annual(2002)$adhdknow
z <- data.table(code=encode(v),label=as.character(as_factor(v)))[,.N,by=.(code,label)]
print(z)
fwrite(z,"GSS/003-two-no-answer-codes/counts.csv")
for (y in c(2022,2024)) {
  a <- annual(y)
  b <- read_dta(Sys.glob("data/gss/*.dta"),col_select=c(year,id))
  stopifnot(all((!a$id %in% b$id[b$year==y])==(a$sample==if(y==2022) 12 else 14)))
}
