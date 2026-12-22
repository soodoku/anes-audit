source("analysis/support.R")
x <- readRDS("data/gss/counts.rds")
s <- compare_sets(x)
fwrite(s,"GSS/studies/results/sets.csv")
fwrite(x[,.(item,year,code,label,n)],"GSS/studies/results/frequencies.csv.gz")
print(s[!is.na(prior_year),.(pairs=.N,items=uniqueN(item),changed=sum(value_change),
  tags=sum(tag_change),dict=sum(dictionary_change),questions=sum(question_change))])
print(s[defined>=2 & answered>=200 & prior_answered>=200 & !dictionary_change,
  .(pairs=.N,items=uniqueN(item),changed=sum(value_change),tags=sum(tag_change))])
different <- function(key,value) {
  z <- x[!is.na(label),.(variants=uniqueN(get(value))),by=c("item",key)][variants>1]
  if (!nrow(z)) return(data.table(item=character(),code=character(),label=character(),first=integer(),last=integer(),count=integer()))
  x[z,on=c("item",key),nomatch=0][,.(first=min(year),last=max(year),count=sum(n)),
                                   by=.(item,code,label)]
}
fwrite(different("code","label"),"GSS/studies/results/label_variants.csv")
fwrite(different("label","code"),"GSS/studies/results/code_variants.csv")
# Search for a code observed frequently on both sides of an otherwise active wave.
d <- x[s[defined>=2 & answered>=200],on=.(item,year),nomatch=0][!is.na(label) & !startsWith(code,".")]
setorder(d,item,code,year)
d[,share:=n/answered]
d[,c("before","left","before_share","after","right","after_share"):=
    c(shift(list(year,n,share)),shift(list(year,n,share),type="lead")),by=.(item,code)]
gaps <- d[n==0 & left>=20 & right>=20 & year-before<=4 & after-year<=4 &
          prior_year==before,.(item,question,code,label,before,left,year,n,answered,after,right,
          min_share=pmin(before_share,after_share))][order(-min_share)]
fwrite(gaps,"GSS/studies/results/gaps.csv")
print(head(gaps,8))
