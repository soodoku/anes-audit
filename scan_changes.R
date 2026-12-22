source("changes.R")
a <- fread("results/observed_codes.csv")[variable!="VCF0004",
    .(survey="ANES",item=variable,year,code=as.character(code),n)]
coverage <- fread("results/coverage.csv")[present>0 & variable %in% unique(a$item)]
stopifnot(nrow(coverage)==uniqueN(a,by=c("item","year")),
          all(coverage[a[,.(stored=sum(n)),by=.(item,year)],
                       on=.(variable=item,year),present==i.stored]))
blank <- coverage[present<cases,.(survey="ANES",item=variable,year,code="blank",n=cases-present)]
other <- fread("results/survey_categories.csv")[!startsWith(wave,"ANES"),
  .(survey=sub("-.*","",wave),item,year=as.integer(sub(".*-","",wave)),
    code=ifelse(is.na(code),"missing",as.character(code)),n)]
out <- changes(rbind(a,blank,other))
fwrite(out,"results/changes.csv")
print(out[,.(flags=.N,items=uniqueN(item),reversals=sum(reversal,na.rm=TRUE)),by=survey])
