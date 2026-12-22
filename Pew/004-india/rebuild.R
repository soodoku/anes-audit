source("Pew/studies/files.R")
india <- function(y) {
  cols <- if(y==2016) c("country","q107","Q10A","Q10B","Q73c","weight") else
                      c("Country","sex","fav_US","fav_China","fav_modi","weight")
  a <- pew(y,col_select=tidyselect::all_of(cols))
  stopifnot(grepl("Modi",attr(a[[cols[5]]],"label")))
  d <- as.data.table(a[as.character(as_factor(a[[cols[1]]]))=="India",cols])
  setnames(d,c("country","sex","us","china","modi","weight"))
  d <- d[,lapply(.SD,as.numeric)]
  stopifnot(all(unlist(d[,.(us,china,modi)]) %in% c(1:4,8,9)))
  d[,.(year=y,n=.N,us_missing=weighted.mean(us>=8,weight),
       both_missing=weighted.mean(us>=8 & china>=8,weight),
       both_missing_modi_answered=weighted.mean(us>=8 & china>=8 & modi<=4,weight),
       modi_missing=weighted.mean(modi>=8,weight),
       favorable=weighted.mean(us<=2,weight),
       favorable_if_answered=weighted.mean(us[us<=4]<=2,weight[us<=4])),by=sex]
}
fwrite(rbindlist(lapply(2016:2017,india)),"Pew/004-india/counts.csv")
