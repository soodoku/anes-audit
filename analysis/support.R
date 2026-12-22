library(data.table)
setDTthreads(2)
# Compare exact labels before any harmonization. Treat missing tags as codes.
compare_sets <- function(x) {
  stopifnot(!anyDuplicated(x,by=c("item","year","code")))
  setorder(x,item,year,code)
  x[,tag:=startsWith(code,".")]
  x[,labelled:=!is.na(label)&!tag]
  s <- x[,.(question=question[1],total=sum(n),answered=sum(n[!tag]),
            values=paste(code[n>0 & !tag],collapse=" "),
            tags=paste(code[n>0 & tag],collapse=" "),
            dictionary=paste(code[labelled],collapse=" "),
            observed=sum(n>0 & !tag),defined=sum(labelled)),by=.(item,year)]
  cols <- c("year","values","tags","dictionary","question","observed","answered")
  s[,paste0("prior_",cols):=shift(.SD),by=item,.SDcols=cols]
  s[,value_change:=values!=prior_values]
  s[,tag_change:=tags!=prior_tags]
  s[,dictionary_change:=dictionary!=prior_dictionary]
  s[,question_change:=question!=prior_question]
  s
}
