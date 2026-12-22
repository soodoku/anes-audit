source("analysis/support.R")
x <- readRDS("data/annual_anes.rds")
x[,item:=tolower(question)]
# Match only unambiguous repeated variable labels. They are short descriptions,
# so identical strings still require checking the actual questionnaires.
x[,unique_field:=uniqueN(field)==1,by=.(item,year)]
x[,has_labels:=any(!is.na(label)),by=.(year,field)]
fwrite(x[,.(year,field,code,n,label)],"ANES/studies/frequencies.csv.gz")
fwrite(unique(x[,.(year,field,question,has_labels)]),"ANES/studies/fields.csv")
d <- x[unique_field & nchar(item)>=12 & has_labels]
d <- d[,if(uniqueN(year)>1) .SD,by=item]
s <- compare_sets(d)
s[unique(d[,.(year,item,field)]),on=.(year,item),field:=i.field]
s[,prior_field:=shift(field),by=item]
fwrite(s,"ANES/studies/sets.csv")
d[,meaning:=tolower(trimws(sub("^-?[0-9]+[.] +","",label)))]
m <- d[n>0 & !is.na(meaning) & meaning!=""]
setorder(m,item,year,code)
m[,c("prev","old_field","old_meaning","old_n"):=shift(list(year,field,meaning,n)),by=.(item,code)]
diff <- m[!is.na(prev)&old_meaning!=meaning,.(question,prev,old_field,old_meaning,old_n,year,field,meaning,n,code)]
fwrite(diff,"ANES/studies/label_changes.csv")
u <- m[,if(.N==1) .SD,by=.(item,meaning,year)]
u[,c("previous","was","previous_field"):=shift(list(year,code,field)),by=.(item,meaning)]
moves <- u[!is.na(previous)&was!=code,.(question,meaning,previous,previous_field,was,year,field,code)]
fwrite(moves,"ANES/studies/code_changes.csv")
print(s[!is.na(prior_year),.(items=uniqueN(item),pairs=.N,changed=sum(value_change))])
print(c(changes=nrow(diff),moves=nrow(moves)))
fwrite(x[field %in% c("V680504","V700151") & n>0,.(year,field,code,label,n)],
       "ANES/024-trust-codes/counts.csv")
fwrite(x[field %in% c("iwrobspost_react1","V168119") & n>0,.(year,field,code,label,n)],
       "ANES/025-interview-reactions/counts.csv")
